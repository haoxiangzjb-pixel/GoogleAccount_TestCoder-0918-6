# C++ 模板交换函数与文件保存

此项目包含一个C++模板函数，用于交换两个变量的值，并将结果保存到随机命名的文件中。

## 功能特性

1. **模板交换函数**: `swapValues<T>(T& a, T& b)` - 可以交换任何类型的两个变量
2. **随机文件名生成**: 基于时间和随机数生成唯一的文件名
3. **数据持久化**: 将交换后的值保存到文件中

## 代码结构

- `swapValues<T>()`: 核心交换函数，使用模板支持任意类型
- `generateRandomFilename()`: 生成基于时间戳和随机数的唯一文件名
- `saveSwapResultToFile<T>()`: 交换值并保存到随机命名文件
- `saveSwapToFileWithBeforeAfter<T>()`: 保存交换前后的值对比

## 使用示例

程序演示了三种数据类型的交换：
- 整数 (int)
- 浮点数 (double) 
- 字符串 (std::string)

每个交换操作都会生成一个随机命名的文件，文件名格式为：`swap_data_YYYYMMDD_HHMMSS_RRRRR.txt`

## 编译和运行

```bash
g++ -o swap_template swap_template.cpp
./swap_template
```

程序会自动生成包含交换结果的文本文件。