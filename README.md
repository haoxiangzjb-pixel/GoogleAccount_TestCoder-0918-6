# Elixir 编译时信息宏

这个项目包含一个Elixir宏，用于在编译时收集信息并将其保存到随机命名的.ex文件中。

## 文件说明

- `macro_info.ex`: 包含 `print_compile_time_info/0` 宏的定义
- `test_macro.exs`: 简单的测试用例
- `example_usage.exs`: 完整的使用示例
- `compile_info_*.ex`: 由宏生成的随机命名文件，包含编译时信息

## 宏功能

`MacroInfo.print_compile_time_info/0` 宏会：

1. 收集编译时信息：
   - 模块名
   - 文件路径
   - 行号
   - 函数名
   - 时间戳

2. 将信息保存到随机命名的.ex文件中（使用时间戳和随机数确保唯一性）

3. 在运行时打印信息到控制台

## 使用方法

```elixir
defmodule ExampleModule do
  require MacroInfo

  def example_function do
    MacroInfo.print_compile_time_info()
    # 你的代码
  end
end
```

## 特点

- 在编译时捕获上下文信息
- 生成唯一命名的文件避免冲突
- 在运行时输出信息供调试使用