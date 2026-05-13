import findspark
from pyspark.sql import SparkSession
from pyspark.sql.functions import col, year, month, hour, desc, rank, split, explode, regexp_replace, round as spark_round
from pyspark.sql.window import Window
from pyspark.sql.functions import count as spark_count
from pyspark.sql.types import IntegerType, DoubleType
import os

findspark.init()

# =====================================================
# 初始化Spark会话和常量
# =====================================================
PROJECT_NAME = 'disaster_analysis_system'
ANALYSIS_TYPE = 'correlation_analysis'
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
df = df.filter(col('event_type') == '发布')
df.cache()

# =====================================================
# 结果保存函数
# =====================================================
def save_analysis_result(result_df, analysis_name):
    """保存分析结果到Hadoop和本地"""
    print(f"\n--- {analysis_name} 分析结果 ---")
    for field in result_df.schema.fields:
        if isinstance(field.dataType, (IntegerType, DoubleType)):
            result_df = result_df.withColumn(field.name, spark_round(col(field.name), 2))
    result_df.show(20)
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

def analyze_level_month_correlation(input_df):
    """5.1 预警等级与月份的关联热力图"""
    df_with_month = input_df.withColumn("month", month(col("release_time")))
    
    # 创建一个交叉表/透视表用于热力图
    result = df_with_month.groupBy("month") \
                          .pivot("warning_level", ["黄色", "橙色", "红色"]) \
                          .count() \
                          .fillna(0) \
                          .withColumnRenamed("黄色", "yellow_warning_count") \
                          .withColumnRenamed("橙色", "orange_warning_count") \
                          .withColumnRenamed("红色", "red_warning_count") \
                          .orderBy("month")
                          
    save_analysis_result(result, "level_month_correlation_heatmap")

def analyze_hotspot_area_evolution(input_df):
    """5.2 历年高发灾害区域演变分析"""
    df_with_year_area = input_df.withColumn("year", year(col("release_time"))) \
                                .withColumn("area", explode(split(regexp_replace(col('affected_area'), r'（[^）]+）|、|，', ','), ","))) \
                                .filter((col('area') != '') & (col('area') != '未知'))

    area_counts_per_year = df_with_year_area.groupBy("year", "area").count()
    
    # 使用窗口函数获取每年Top3的区域
    windowSpec = Window.partitionBy("year").orderBy(desc("count"))
    top3_areas_per_year = area_counts_per_year.withColumn("rank", rank().over(windowSpec)) \
                                               .filter(col("rank") <= 3) \
                                               .orderBy("year", "rank")
                                               
    save_analysis_result(top3_areas_per_year, "hotspot_area_evolution_yearly")

def analyze_time_level_correlation(input_df):
    """5.3 预警发布时段与等级的关联分析"""
    df_with_hour = input_df.withColumn("hour", hour(col("release_time")))
    
    result = df_with_hour.groupBy("hour") \
                         .pivot("warning_level", ["黄色", "橙色", "红色"]) \
                         .count() \
                         .fillna(0) \
                         .withColumnRenamed("黄色", "yellow_warning_count") \
                         .withColumnRenamed("橙色", "orange_warning_count") \
                         .withColumnRenamed("红色", "red_warning_count") \
                         .orderBy("hour")
                         
    save_analysis_result(result, "time_level_correlation_hourly")

# =====================================================
# 主执行流程
# =====================================================
def main():
    """主执行函数"""
    try:
        analyze_level_month_correlation(df)
        analyze_hotspot_area_evolution(df)
        analyze_time_level_correlation(df)
        print("\n所有关联对比分析已完成！")
    except Exception as e:
        print(f"分析过程中发生错误: {e}")
    finally:
        df.unpersist()
        spark.stop()

if __name__ == "__main__":
    main() 