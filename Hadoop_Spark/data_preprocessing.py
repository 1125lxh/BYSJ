import os
import re
import pandas as pd
import numpy as np
import findspark
from pyspark.sql import SparkSession
import warnings

warnings.filterwarnings('ignore')

# 初始化Spark
findspark.init()
spark = SparkSession.builder.appName("disaster_analysis_system_preprocessing").getOrCreate()

# =====================================================
# 步骤1: 定义常量与路径
# =====================================================
PROJECT_NAME = 'disaster_analysis_system'
INPUT_FILENAME = '气象地质灾害.csv'
OUTPUT_FILENAME = 'preprocessed_disaster_data'
LOCAL_DATA_PATH = os.path.join('dataset', INPUT_FILENAME)
LOCAL_OUTPUT_PATH = os.path.join('output', f'{OUTPUT_FILENAME}.csv')
HADOOP_OUTPUT_PATH = f"hdfs://127.0.0.1:9000/{PROJECT_NAME}/output/{OUTPUT_FILENAME}"

# 中文列名到英文列名的映射
COLUMN_MAPPING = {
    '预警信号结束时间': 'end_time',
    '公众网状态': 'public_net_status',
    '预警发布时间': 'release_time',
    '发布状态': 'status',
    '不包含提醒级信号文本': 'simplified_text',
    '公众短信内容': 'sms_content',
    '信号掩码': 'signal_mask',
    '创建时间': 'create_time',
    '记录号': 'record_id',
    'KEYID': 'key_id',
    '短信发布状态': 'sms_status',
    '信号文本': 'signal_text'
}

# =====================================================
# 步骤2: 读取并初步清洗数据
# =====================================================
print("正在读取原始数据...")
df = pd.read_csv(LOCAL_DATA_PATH, encoding='utf-8')
df.rename(columns=COLUMN_MAPPING, inplace=True)
print(f"原始数据行数: {df.shape[0]}, 列数: {df.shape[1]}")

# 替换占位符'-'为NaN
df.replace('-', np.nan, inplace=True)

# 删除无关紧要或几乎全为空的列
df.drop(columns=['key_id', 'signal_mask', 'public_net_status', 'sms_status', 'simplified_text'], inplace=True)

# =====================================================
# 步骤3: 时间处理与无效数据过滤
# =====================================================
print("正在处理时间并过滤无效数据...")
# 转换时间列为datetime对象，格式为YYYYMMDDHHMMSS
for col in ['release_time', 'end_time', 'create_time']:
    df[col] = pd.to_datetime(df[col], format='%Y%m%d%H%M%S', errors='coerce')

# 过滤掉发布时间无效的记录
df.dropna(subset=['release_time'], inplace=True)

# 过滤掉测试数据和无效年份
df = df[~df['sms_content'].str.contains("测试|忽略", na=False)]
df = df[df['release_time'].dt.year.isin(range(2010, 2025))]

# =====================================================
# 步骤4: 特征工程 - 从文本中提取信息
# =====================================================
print("正在进行特征工程...")

# 提取预警等级
def get_warning_level(text):
    if isinstance(text, str):
        if '红色' in text: return '红色'
        if '橙色' in text: return '橙色'
        if '黄色' in text or '三-级' in text: return '黄色'
    return '未知'
df['warning_level'] = df['sms_content'].apply(get_warning_level)

# 提取影响区域
def get_affected_area(text):
    if not isinstance(text, str):
        return '未知'
    # 匹配 "对我市" 或 "现对" 之后，"发布" 之前的区域信息
    match = re.search(r'(?:对我市|现对|对)([\w\s（）、，(区|街道|办事处|全市陆域|深汕特别合作区)]+?)发布', text)
    if match:
        return match.group(1).strip()
    # 兼容从'信号文本'提取的格式
    match_signal = re.match(r'([^,]+),地质灾害', text)
    if match_signal:
        return match_signal.group(1).strip()
    return '未知'
df['affected_area'] = df['sms_content'].apply(get_affected_area)

# 定义事件类型
df['event_type'] = np.where(df['sms_content'].str.contains("取消", na=False), '取消', '发布')

# 提取发布机构
def get_release_organization(text):
    if isinstance(text, str):
        match = re.search(r'(市规划和自然资源局|市规划和国土资源委员会)与(市气象局)', text)
        if match:
            return f"{match.group(1)}|{match.group(2)}"
    return '未知'
df['release_organization'] = df['sms_content'].apply(get_release_organization)

# 计算预警持续时长（小时）
df['duration_hours'] = (df['end_time'] - df['release_time']).dt.total_seconds() / 3600
# 修正因取消预警等导致的负时长
df.loc[df['duration_hours'] < 0, 'duration_hours'] = np.nan

# =====================================================
# 步骤5: 数据最终处理与规范化
# =====================================================
print("正在进行最终数据规范化...")
# 选择最终需要的列
final_columns = [
    'release_time', 'end_time', 'status', 'sms_content', 'record_id',
    'warning_level', 'affected_area', 'event_type', 'release_organization', 'duration_hours'
]
df = df[final_columns]

# 处理剩余的缺失值
df['duration_hours'].fillna(0, inplace=True)
for col in ['warning_level', 'affected_area', 'release_organization']:
    df[col].replace('未知', np.nan, inplace=True)
    df[col].fillna('未知', inplace=True)

# 确保数值类型精度
df['duration_hours'] = df['duration_hours'].round(2)
df['status'] = pd.to_numeric(df['status'], errors='coerce').fillna(0).astype(int)

# =====================================================
# 步骤6: 验证并展示结果
# =====================================================
print(f"清洗后数据行数: {df.shape[0]}, 列数: {df.shape[1]}")
print("\n清洗并处理后的数据示例:")
print(df.head())
print("\n数据结构:")
df.info()
print("\n缺失值检查:")
print(df.isnull().sum())

# =====================================================
# 步骤7: 保存处理后的数据
# =====================================================
print("正在保存预处理后的数据...")

# 创建本地输出目录
os.makedirs('output', exist_ok=True)

# 保存到本地（单个CSV文件）
df.to_csv(LOCAL_OUTPUT_PATH, index=False, encoding='utf-8')
print(f"数据已保存到本地: {LOCAL_OUTPUT_PATH}")

# 转换为Spark DataFrame并保存到Hadoop
try:
    preprocessed_spark_df = spark.createDataFrame(df)
    preprocessed_spark_df.write.mode('overwrite').csv(HADOOP_OUTPUT_PATH, header=True)
    print(f"数据已保存到Hadoop: {HADOOP_OUTPUT_PATH}")
except Exception as e:
    print(f"保存到Hadoop时出错: {e}")

spark.stop()
print("数据预处理完成!") 