import uuid

# 模拟Scala样例类的概念，使用Python数据类
from dataclasses import dataclass

@dataclass
class Point:
    x: float
    y: float
    
    def __str__(self):
        return f"Point({self.x}, {self.y})"

# 创建一个坐标点实例
point = Point(3.5, 4.2)
print(f"创建的坐标点: {point}")

# 生成随机文件名并保存坐标点
file_name = f"point_{str(uuid.uuid4())[:8]}.txt"
with open(file_name, 'w') as f:
    f.write(str(point))

print(f"坐标点已保存到文件: {file_name}")