# Elixir 编译时信息宏

此项目定义了一个Elixir宏，用于在编译时收集并保存编译信息到随机命名的.ex文件中。

## 功能

- 在编译时收集模块信息（模块名、文件路径、行号）
- 记录编译时间戳
- 生成随机文件名以避免冲突
- 将编译信息保存到随机命名的.ex文件中
- 打印编译时信息到控制台

## 实现细节

`CompilerInfo.print_compile_time_info/0` 宏使用了以下Elixir特性：

1. `__CALLER__` - 获取调用宏的上下文信息
2. `:crypto.strong_rand_bytes/1` - 生成加密安全的随机字节
3. `DateTime.utc_now/0` - 获取当前UTC时间
4. `File.write!/2` - 将信息写入文件
5. `quote` 和 `unquote` - 用于宏代码生成

## 使用方法

在Elixir模块中引入并使用宏：

```elixir
defmodule MyModule do
  require CompilerInfo
  
  @compile_info CompilerInfo.print_compile_time_info()
  
  def get_compilation_info do
    @compile_info
  end
end
```

## 输出

每次使用宏时，都会：
1. 在控制台打印编译信息
2. 创建一个格式为 `compile_info_[随机字符串].ex` 的文件
3. 文件中包含编译时的模块信息和时间戳

## 示例输出文件

生成的文件包含模块信息和一个可访问这些信息的模块：

```elixir
# Compile-time information generated at 2025-10-23T16:24:36.997663Z
# Module: TestModule
# File: /workspace/compiler_info_macro.ex
# Line: 67

defmodule CompileInfo do
  def get_info do
    %{
      module: TestModule,
      file: "/workspace/compiler_info_macro.ex",
      line: 67,
      compile_time: "2025-10-23T16:24:36.997663Z",
      random_file: "compile_info_5d6e721f9cae6260.ex"
    }
  end
end
```