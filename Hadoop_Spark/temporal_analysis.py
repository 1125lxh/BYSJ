import findspark
from pyspark.sql import SparkSession
from pyspark.sql.functions import col, year, month, hour, desc
from pyspark.sql.functions import count as spark_count, avg as spark_avg
from pyspark.sql.functions import min as spark_min, max as spark_max, round as spark_round
from pyspark.sql.types import IntegerType, DoubleType
import os

findspark.init()

# =====================================================
# 初始化Spark会话和常量
# =====================================================
PROJECT_NAME = 'disaster_analysis_system'
ANALYSIS_TYPE = 'temporal_analysis'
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
# 过滤掉非发布的事件，确保分析的准确性
df = df.filter(col('event_type') == '发布')
df.cache() # 缓存数据以提高后续分析性能

print(f"读取的数据行数: {df.count()}, 列数: {len(df.columns)}")
df.printSchema()

# =====================================================
# 结果保存函数
# =====================================================
def save_analysis_result(result_df, analysis_name):
    """保存分析结果到Hadoop和本地"""
    print(f"\n--- {analysis_name} 分析结果 ---")
    
    # 确保所有数值列保留2位小数
    for field in result_df.schema.fields:
        if isinstance(field.dataType, (IntegerType, DoubleType)):
            result_df = result_df.withColumn(field.name, spark_round(col(field.name), 2))
            
    result_df.show(10)
    
    # 本地输出路径
    os.makedirs(LOCAL_OUTPUT_DIR, exist_ok=True)
    local_path = os.path.join(LOCAL_OUTPUT_DIR, f"{analysis_name}.csv")
    
    # 保存到本地为单个CSV文件
    result_df.toPandas().to_csv(local_path, index=False, encoding='utf-8')
    print(f"分析结果已保存到本地: {local_path}")
    
    # 保存到Hadoop
    hadoop_path = f"hdfs://127.0.0.1:9000/{PROJECT_NAME}/output/{ANALYSIS_TYPE}/{analysis_name}"
    result_df.write.mode('overwrite').csv(hadoop_path, header=True)
    print(f"分析结果已保存到Hadoop: {hadoop_path}")

# =====================================================
# 分析函数定义
# =====================================================

def analyze_yearly_trend(input_df):
    """1.1 年度预警趋势分析"""
    result = input_df.withColumn("year", year(col("release_time"))) \
                     .groupBy("year") \
                     .agg(spark_count("*").alias("warning_count")) \
                     .orderBy("year")
    save_analysis_result(result, "yearly_warning_trend")

def analyze_monthly_distribution(input_df):
    """1.2 月度预警分布分析"""
    result = input_df.withColumn("month", month(col("release_time"))) \
                     .groupBy("month") \
                     .agg(spark_count("*").alias("warning_count")) \
                     .orderBy("month")
    save_analysis_result(result, "monthly_warning_distribution")

def analyze_hourly_distribution(input_df):
    """1.3 小时预警时段分析"""
    result = input_df.withColumn("hour", hour(col("release_time"))) \
                     .groupBy("hour") \
                     .agg(spark_count("*").alias("warning_count")) \
                     .orderBy("hour")
    save_analysis_result(result, "hourly_warning_distribution")

def analyze_duration_distribution(input_df):
    """1.4 平均预警持续时长分析"""
    result = input_df.agg(
        spark_round(spark_avg("duration_hours"), 2).alias("average_duration_hours"),
        spark_round(spark_max("duration_hours"), 2).alias("max_duration_hours"),
        spark_round(spark_min("duration_hours"), 2).alias("min_duration_hours")
    )
    save_analysis_result(result, "warning_duration_distribution")

# =====================================================
# 主执行流程
# =====================================================
def main():
    """主执行函数"""
    try:
        analyze_yearly_trend(df)
        analyze_monthly_distribution(df)
        analyze_hourly_distribution(df)
        analyze_duration_distribution(df)
        print("\n所有时间规律分析已完成！")
    except Exception as e:
        print(f"分析过程中发生错误: {e}")
    finally:
        df.unpersist() # 释放缓存
        spark.stop()

if __name__ == "__main__":
    main() 