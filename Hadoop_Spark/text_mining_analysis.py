import findspark
from pyspark.sql import SparkSession
from pyspark.sql.functions import col, udf, explode, split, lower, regexp_replace, desc, rank
from pyspark.sql.types import ArrayType, StringType
from pyspark.sql.window import Window
from pyspark.ml.feature import HashingTF, IDF, Tokenizer
import jieba
import os
import re

findspark.init()

# =====================================================
# 初始化Spark会话和常量
# =====================================================
PROJECT_NAME = 'disaster_analysis_system'
ANALYSIS_TYPE = 'text_mining_analysis'
# INPUT_DATA_PATH = f"hdfs://127.0.0.1:9000/{PROJECT_NAME}/output/preprocessed_disaster_data"
# --- 修正: 改为从本地文件系统读取预处理好的数据 ---
PREPROCESSED_FILENAME = 'preprocessed_disaster_data.csv'
INPUT_DATA_PATH = os.path.join('output', PREPROCESSED_FILENAME)
LOCAL_OUTPUT_DIR = os.path.join('output', ANALYSIS_TYPE)

spark = SparkSession.builder.appName(f"{PROJECT_NAME}_{ANALYSIS_TYPE}").getOrCreate()

# =====================================================
# 读取预处理后的数据
# =====================================================
print(f"从本地路径读取预处理后的数据: {INPUT_DATA_PATH}")
df = spark.read.csv(INPUT_DATA_PATH, header=True, inferSchema=True)
df = df.filter((col('event_type') == '发布') & (col('sms_content').isNotNull()))
df.cache()

# =====================================================
# 结果保存函数
# =====================================================
def save_analysis_result(result_df, analysis_name):
    """保存分析结果到Hadoop和本地"""
    print(f"\n--- {analysis_name} 分析结果 ---")
    result_df.show(20, truncate=False)
    os.makedirs(LOCAL_OUTPUT_DIR, exist_ok=True)
    local_path = os.path.join(LOCAL_OUTPUT_DIR, f"{analysis_name}.csv")
    result_df.toPandas().to_csv(local_path, index=False, encoding='utf-8')
    print(f"分析结果已保存到本地: {local_path}")
    hadoop_path = f"hdfs://127.0.0.1:9000/{PROJECT_NAME}/output/{ANALYSIS_TYPE}/{analysis_name}"
    result_df.write.mode('overwrite').csv(hadoop_path, header=True)
    print(f"分析结果已保存到Hadoop: {hadoop_path}")

# =====================================================
# 分析函数定义
# =====================================================

def analyze_word_frequency(input_df):
    """4.1 预警内容高频词汇分析 (词云)"""
    # 定义停用词列表
    stopwords = ['的', '了', '我市', '市', '区', '与', '在', '和', '等', '根据', '目前', '情况', '结合', '发布', '请', '做好', '工作', '将', '至']
    
    # 定义Jieba分词的UDF
    def segment_text(text):
        if not text: return []
        # 移除特殊字符和数字
        text = re.sub(r'[【】\s\d-]', '', text)
        seg_list = jieba.cut(text, cut_all=False)
        return [word for word in seg_list if word not in stopwords and len(word) > 1]

    segment_udf = udf(segment_text, ArrayType(StringType()))
    
    # 应用UDF并统计词频
    words_df = input_df.withColumn("words", segment_udf(col("sms_content")))
    word_freq_df = words_df.withColumn("word", explode(col("words"))) \
                           .groupBy("word") \
                           .count() \
                           .orderBy(desc("count")) \
                           .limit(100) # 取前100个高频词
                           
    save_analysis_result(word_freq_df, "word_frequency_for_wordcloud")

def analyze_tfidf_by_area(input_df):
    """4.2 不同区域预警关键词差异分析 (TF-IDF)"""
    # 预处理和展开区域
    df_area = input_df.withColumn("area", explode(split(regexp_replace(col('affected_area'), r'（[^）]+）|、|，', ','), ","))) \
                        .filter((col('area') != '') & (col('area') != '未知'))
    
    # 使用Tokenizer进行分词
    tokenizer = Tokenizer(inputCol="sms_content", outputCol="words")
    words_data = tokenizer.transform(df_area)
    
    # 计算TF
    hashingTF = HashingTF(inputCol="words", outputCol="rawFeatures", numFeatures=2000)
    featurized_data = hashingTF.transform(words_data)
    
    # 计算IDF
    idf = IDF(inputCol="rawFeatures", outputCol="features")
    idf_model = idf.fit(featurized_data)
    tfidf_data = idf_model.transform(featurized_data)
    
    # TF-IDF结果难以直接展示，此处简化为统计各区最独特的高频词
    # 此处提供一个简化的实现：统计每个区域内最常见的前5个词
    def segment_text_simple(text):
        if not text: return []
        text = re.sub(r'[【】\s\d-]', '', text)
        return [word for word in jieba.cut(text, cut_all=False) if len(word) > 1]
    
    segment_udf = udf(segment_text_simple, ArrayType(StringType()))
    
    area_words_df = df_area.withColumn("words", segment_udf(col("sms_content")))
    area_word_exploded = area_words_df.withColumn("word", explode(col("words")))
    
    area_word_freq = area_word_exploded.groupBy("area", "word").count().orderBy("area", desc("count"))
    
    # 使用窗口函数获取每个区域Top5的关键词
    
    windowSpec = Window.partitionBy("area").orderBy(desc("count"))
    top_keywords_per_area = area_word_freq.withColumn("rank", rank().over(windowSpec)) \
                                        .filter(col("rank") <= 5) \
                                        .select("area", "word", "count")
                                        
    save_analysis_result(top_keywords_per_area, "top5_keywords_per_area")


def analyze_protective_measures(input_df):
    """4.3 防御措施关键词分析"""
    # 定义防御性措施相关的关键词
    protective_keywords = ["转移", "远离", "停止", "避免", "防御", "巡查", "值守", "安置", "关闭"]
    
    # 将关键词列表转换为PySpark的DataFrame，以便后续操作
    from pyspark.sql.functions import lit
    keywords_df = spark.createDataFrame([(word,) for word in protective_keywords], ["keyword"])
    
    # 使用交叉连接（crossJoin）来计算每个关键词在所有短信中出现的次数
    # 这是一种高效的并行计算方式
    result_df = input_df.crossJoin(keywords_df) \
                        .filter(col("sms_content").contains(col("keyword"))) \
                        .groupBy("keyword") \
                        .count() \
                        .orderBy(desc("count"))

    save_analysis_result(result_df, "protective_measures_keywords")


# =====================================================
# 主执行流程
# =====================================================
def main():
    """主执行函数"""
    try:
        analyze_word_frequency(df)
        analyze_tfidf_by_area(df)
        analyze_protective_measures(df) # <-- 更新调用
        print("\n所有文本挖掘分析已完成！")
    except Exception as e:
        print(f"分析过程中发生错误: {e}")
    finally:
        df.unpersist()
        spark.stop()

if __name__ == "__main__":
    main() 