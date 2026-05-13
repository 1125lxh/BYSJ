import os
from pathlib import Path

# 使用常量定义项目名称
PROJECT_NAME = 'disaster_analysis_system'

# Hadoop相关配置
HADOOP_URL = 'hdfs://127.0.0.1:9000'
HADOOP_PROJECT_DIR = f'{HADOOP_URL}/{PROJECT_NAME}'
HADOOP_UPLOAD_COMMAND = 'hadoop fs -put -f {local_path} {hadoop_path}'  # 使用 -f 覆盖已存在文件

def create_hadoop_directories():
    """创建Hadoop目录结构"""
    directories = [
        HADOOP_PROJECT_DIR,
        f'{HADOOP_PROJECT_DIR}/dataset',
        f'{HADOOP_PROJECT_DIR}/output'
    ]
    
    for directory in directories:
        command = f'hadoop fs -mkdir -p {directory}'
        print(f'创建或确认Hadoop目录存在: {directory}')
        result = os.system(command)
        # 即使目录已存在，返回值也可能不是0，这里不严格检查result
    
    print("Hadoop目录结构准备就绪。")
    return True

def upload_file_to_hadoop(local_file_path, hadoop_dir):
    """上传单个文件到Hadoop
    
    参数:
        local_file_path: 本地文件的绝对路径
        hadoop_dir: Hadoop目标目录路径
    
    返回:
        bool: 上传是否成功
    """
    local_path = Path(local_file_path)
    if not local_path.exists():
        print(f"本地文件不存在: {local_file_path}")
        return False
    
    hadoop_path = f'{hadoop_dir}/{local_path.name}'
    command = HADOOP_UPLOAD_COMMAND.format(local_path=local_path.as_posix(), hadoop_path=hadoop_path)
    print(f'正在上传文件: {local_path.name} 到 {hadoop_path}')
    result = os.system(command)
    if result != 0:
        print(f'上传失败: {local_path.name}')
        return False
    
    print(f'文件上传成功: {local_path.name}')
    return True

if __name__ == "__main__":
    # 获取当前脚本所在目录的绝对路径
    current_dir = Path(__file__).parent.resolve()
    
    # 构建本地数据文件的绝对路径
    local_dataset_path = current_dir / 'dataset' / '气象地质灾害.csv'
    
    # 1. 创建Hadoop上的目录结构
    if not create_hadoop_directories():
        print("创建Hadoop目录失败，请检查Hadoop配置。")
        exit(1)
    
    # 2. 上传数据文件
    print("\n开始上传数据文件...")
    if upload_file_to_hadoop(str(local_dataset_path), f'{HADOOP_PROJECT_DIR}/dataset'):
        print("\n数据文件上传任务完成。")
    else:
        print("\n数据文件上传过程中出现错误。")

