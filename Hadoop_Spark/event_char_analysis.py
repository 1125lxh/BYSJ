import findspark
from pyspark.sql import SparkSession
from pyspark.sql.functions import col, desc, lit
from pyspark.sql.functions import count as spark_count, avg as spark_avg, round as spark_round, sum as spark_sum
from pyspark.sql.types import IntegerType, DoubleType
import os

findspark.init()

# =====================================================
# 初始化Spark会话和常量
# =====================================================
PROJECT_NAME = 'disaster_analysis_system'
ANALYSIS_TYPE = 'event_char_analysis'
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
df.cache()

print(f"读取的数据行数: {df.count()}, 列数: {len(df.columns)}")
df.printSchema()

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

def analyze_warning_level_distribution(input_df):
    """3.1 不同预警等级分布统计"""
    # 只针对“发布”事件进行统计
    df_published = input_df.filter(col('event_type') == '发布')
    
    total_warnings = df_published.count()
    if total_warnings == 0:
        print("没有有效的发布事件可供分析。")
        return

    result = df_published.groupBy("warning_level") \
                         .agg(spark_count("*").alias("count")) \
                         .withColumn("total_count", lit(total_warnings)) \
                         .withColumn("percentage", spark_round((col("count") / col("total_count")) * 100, 2)) \
                         .orderBy(desc("count"))
                         
    save_analysis_result(result, "warning_level_distribution")

def analyze_duration_by_level(input_df):
    """3.2 不同等级预警的平均持续时长"""
    # 只分析有时长的“发布”事件
    df_filtered = input_df.filter((col('event_type') == '发布') & (col('duration_hours') > 0))

    result = df_filtered.groupBy("warning_level") \
                        .agg(spark_round(spark_avg("duration_hours"), 2).alias("average_duration_hours")) \
                        .orderBy(desc("average_duration_hours"))
                        
    save_analysis_result(result, "average_duration_by_level")

def analyze_event_type_distribution(input_df):
    """3.3 预警发布与取消状态分析"""
    result = input_df.groupBy("event_type") \
                     .agg(spark_count("*").alias("count")) \
                     .orderBy(desc("count"))

    save_analysis_result(result, "event_type_distribution")

# =====================================================
# 主执行流程
# =====================================================
def main():
    """主执行函数"""
    try:
        analyze_warning_level_distribution(df)
        analyze_duration_by_level(df)
        analyze_event_type_distribution(df)
        print("\n所有事件特征分析已完成！")
    except Exception as e:
        print(f"分析过程中发生错误: {e}")
    finally:
        df.unpersist()
        spark.stop()

if __name__ == "__main__":
    main() 