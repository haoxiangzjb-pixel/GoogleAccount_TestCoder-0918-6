import datetime
import random
import os
import inspect
from functools import wraps

def print_compilation_info(cls):
    """模拟Elixir宏的Python装饰器，打印编译时信息并保存到随机命名的.ex文件中"""
    
    # 获取当前时间戳和随机数生成随机文件名
    timestamp = int(datetime.datetime.now().timestamp())
    random_suffix = random.randint(100000, 999999)
    filename = f"compilation_info_{timestamp}_{random_suffix}.ex"
    
    # 获取类定义的信息
    try:
        source_file = inspect.getfile(cls)
    except:
        source_file = "unknown"
    
    # 准备要保存的信息
    info = {
        'class': cls.__name__,
        'file': source_file,
        'creation_time': datetime.datetime.now().isoformat(),
        'node': 'python_process'
    }
    
    # 将信息转换为类似Elixir格式的字符串
    info_str = f'''# 编译时信息
Module: {info['class']}
File: {info['file']}
Compilation Time: {info['creation_time']}
Node: {info['node']}
'''
    
    # 将信息写入随机命名的文件
    with open(filename, 'w', encoding='utf-8') as f:
        f.write(info_str)
    
    # 打印信息到控制台
    print(f"Compilation Info for {info['class']}:")
    print(f"File: {info['file']}")
    print(f"Compilation Time: {info['creation_time']}")
    print(f"Info saved to: {filename}")
    
    return cls

# 使用示例
@print_compilation_info
class TestModule:
    def test_function(self):
        return "ok"

# 创建实例以触发装饰器
test_instance = TestModule()