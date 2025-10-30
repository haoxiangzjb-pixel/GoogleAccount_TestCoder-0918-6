import random
import string

# 模拟Scala样例类Point的定义和实例化
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y
    
    def __str__(self):
        return f"Point({self.x}, {self.y})"
    
    def __repr__(self):
        return self.__str__()

# 创建一个Point实例（模拟Scala样例类的实例）
point = Point(3.5, 7.2)
print(f"创建的坐标点: {point}")

# 生成随机文件名
random_filename = f"point_{''.join(random.choices(string.ascii_letters + string.digits, k=8))}.txt"

# 将坐标点信息写入文件
with open(random_filename, 'w') as file:
    file.write(str(point))

print(f"坐标点已保存到文件: {random_filename}")

# 验证文件内容
with open(random_filename, 'r') as file:
    content = file.read()
    print(f"文件内容: {content}")