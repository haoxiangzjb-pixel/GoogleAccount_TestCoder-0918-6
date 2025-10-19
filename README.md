# Elixir 编译时信息宏

## 概述

此项目包含一个Elixir宏，用于在编译时收集并打印信息，然后将这些信息保存到一个随机命名的.ex文件中。

## 代码说明

`compile_info_macro.ex` 文件包含以下组件：

1. `CompileInfoMacro` 模块 - 包含主要的宏定义
2. `print_compile_info/1` 宏 - 用于收集和保存编译时信息
3. `ExampleModule` - 演示如何使用宏的示例模块

## 宏功能

`print_compile_info/1` 宏在编译时执行以下操作：

1. 生成包含时间戳和随机后缀的唯一文件名
2. 收集以下编译时信息：
   - 当前模块名
   - 源文件路径
   - 当前行号
   - 当前函数名
   - 时间戳
   - 节点信息
   - Elixir版本
   - OTP版本
3. 将信息保存到随机命名的.ex文件
4. 在编译时打印信息到控制台

## 使用方法

要使用此宏，请执行以下步骤：

1. 确保系统已安装Elixir
2. 运行命令：`elixir compile_info_macro.ex`

编译时，宏会输出类似以下的信息：
```
编译时信息:
%{
  module: ExampleModule,
  file: "compile_info_macro.ex",
  line: 44,
  function: nil,
  timestamp: 1700000000,
  node: :nonode@nohost,
  elixir_version: "1.15.0",
  otp_version: "26.0"
}
编译时信息已保存到文件: compile_info_1700000000_1234.ex
```

同时，还会生成一个随机命名的.ex文件，其中包含编译时信息。

## 文件结构

- `compile_info_macro.ex` - 主要的Elixir宏定义
- `compile_info_*.ex` - 随机命名的输出文件（编译时生成）

## 注意事项

- 由于宏在编译时执行，所以必须在编译期间调用
- 随机文件名确保每次编译生成不同的文件
- 生成的文件包含完整的编译时上下文信息