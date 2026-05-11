def factorial(n):
    """计算非负整数n的阶乘"""
    if n < 0:
        raise ValueError("阶乘仅对非负整数定义")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result


if __name__ == "__main__":
    # 简单测试
    test_values = [0, 1, 5, 10]
    for val in test_values:
        print(f"{val}! = {factorial(val)}")
