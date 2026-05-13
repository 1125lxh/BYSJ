import findspark
from pyspark.sql import SparkSession
from pyspark.sql.functions import col, split, explode, desc, regexp_replace
from pyspark.sql.functions import count as spark_count, avg as spark_avg, round as spark_round
from pyspark.sql.types import IntegerType, DoubleType
import os

findspark.init()

# =====================================================
# 初始化Spark会话和常量
# =====================================================
PROJECT_NAME = 'disaster_analysis_system'
ANALYSIS_TYPE = 'spatial_analysis'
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
df = df.filter((col('event_type') == '发布') & (col('affected_area') != '未知'))
df.cache()

print(f"读取的数据行数: {df.count()}, 列数: {len(df.columns)}")
df.printSchema()

# =====================================================
# 数据预处理：展开影响区域
# =====================================================
# 注意：'affected_area'可能包含'宝安区（石岩街道）'或'罗湖区、南山区'等格式
# 先进行标准化，去除括号内容和中英文逗号等分隔符
df_area_cleaned = df.withColumn("area_cleaned", regexp_replace(col('affected_area'), r'（[^）]+）', '')) \
                     .withColumn("area_cleaned", regexp_replace(col('area_cleaned'), r'、|，', ','))

# 展开每个区域为单独的行
df_exploded = df_area_cleaned.withColumn("area", explode(split(col("area_cleaned"), ",")))
df_exploded = df_exploded.filter(col('area') != '') # 过滤掉空字符串
df_exploded.cache()

# =====================================================
# 结果保存函数
# =====================================================
def save_analysis_result(result_df, analysis_name):
    """保存分析结果到Hadoop和本地"""
    print(f"\n--- {analysis_name} 分析结果 ---")
    for field in result_df.schema.fields:
        if isinstance(field.dataType, (IntegerType, DoubleType)):
            result_df = result_df.withColumn(field.name, spark_round(col(field.name), 2))
    result_df.show(10)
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

def analyze_area_frequency(input_df):
    """2.1 各行政区预警频次分析"""
    result = input_df.groupBy("area") \
                     .agg(spark_count("*").alias("warning_count")) \
                     .orderBy(desc("warning_count"))
    save_analysis_result(result, "area_warning_frequency")

def analyze_high_level_warning_by_area(input_df):
    """2.2 各行政区高等级预警分析"""
    result = input_df.filter(col("warning_level").isin(["橙色", "红色"])) \
                     .groupBy("area") \
                     .agg(spark_count("*").alias("high_level_warning_count")) \
                     .orderBy(desc("high_level_warning_count"))
    save_analysis_result(result, "area_high_level_warning")

def analyze_warning_level_composition_by_area(input_df):
    """2.3 各行政区预警等级构成分析"""
    result = input_df.groupBy("area", "warning_level") \
                     .agg(spark_count("*").alias("count")) \
                     .orderBy("area", desc("count"))
    save_analysis_result(result, "area_warning_level_composition")

def analyze_average_duration_by_area(input_df):
    """2.4 各行政区平均预警时长分析"""
    result = input_df.groupBy("area") \
                     .agg(spark_round(spark_avg("duration_hours"), 2).alias("average_duration_hours")) \
                     .orderBy(desc("average_duration_hours"))
    save_analysis_result(result, "area_average_warning_duration")

# =====================================================
# 主执行流程
# =====================================================
def main():
    """主执行函数"""
    try:
        analyze_area_frequency(df_exploded)
        analyze_high_level_warning_by_area(df_exploded)
        analyze_warning_level_composition_by_area(df_exploded)
        analyze_average_duration_by_area(df_exploded)
        print("\n所有空间分布分析已完成！")
    except Exception as e:
        print(f"分析过程中发生错误: {e}")
    finally:
        df.unpersist()
        df_exploded.unpersist()
        spark.stop()

if __name__ == "__main__":
    main() 