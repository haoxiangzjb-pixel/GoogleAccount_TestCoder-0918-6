import random
import string
from dataclasses import dataclass
from typing import Tuple

# 使用dataclass定义一个类来表示坐标点，类似Scala的case class
@dataclass
class Point:
    x: float
    y: float
    
    def __str__(self):
        return f"Point({self.x}, {self.y})"
    
    def to_file(self, filename: str):
        """将坐标点信息保存到文件"""
        with open(filename, 'w') as f:
            f.write(str(self))

def generate_random_filename(extension: str = "txt") -> str:
    """生成随机文件名"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"point_{random_string}.{extension}"

# 创建一个坐标点实例
point = Point(3.5, 4.2)

# 生成随机文件名
random_filename = generate_random_filename()

# 将坐标点信息保存到随机命名的文件中
point.to_file(random_filename)

print(f"坐标点已保存到文件: {random_filename}")
print(f"坐标点信息: {point}")

# 验证文件内容
with open(random_filename, 'r') as f:
    content = f.read()
    print(f"文件内容: {content}")