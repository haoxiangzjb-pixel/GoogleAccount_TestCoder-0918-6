# Elixir 编译时信息宏

这个项目定义了一个Elixir宏，用于打印编译时信息并将其保存到随机命名的.ex文件中。

## 宏功能

`CompileInfoMacro.print_compile_info` 宏会：

1. 收集编译时信息：
   - 文件名
   - 行号
   - 模块名
   - 函数名
   - 时间戳
   - 节点信息

2. 在编译时打印这些信息到控制台

3. 将信息保存到一个随机命名的.ex文件中（格式为 `compile_info_[随机字符串].ex`）

## 使用方法

```elixir
defmodule ExampleModule do
  import CompileInfoMacro

  def example_function do
    print_compile_info
    "Function executed"
  end
end
```

当编译包含此宏调用的代码时，将在控制台打印编译时信息，并创建一个包含相同信息的.ex文件。

## 实现细节

宏使用 `__CALLER__` 特殊形式来获取调用方的上下文信息，并使用 `:crypto.strong_rand_bytes/1` 生成安全的随机后缀用于文件名，以避免冲突。