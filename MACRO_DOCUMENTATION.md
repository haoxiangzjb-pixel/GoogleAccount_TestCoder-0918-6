# Elixir 编译时信息宏

## 概述

我们创建了一个名为 `CompilerInfo.print_compilation_info/0` 的 Elixir 宏，它可以在编译时收集并打印关于当前编译环境的信息，并将这些信息保存到一个随机命名的 `.ex` 文件中。

## 宏的功能

`CompilerInfo.print_compilation_info/0` 宏执行以下操作：

1. **收集编译时信息**：
   - 时间戳（UTC时间）
   - 当前文件路径
   - 当前行号
   - 当前模块名
   - 当前函数名（如果在函数内部）
   - 当前节点
   - Elixir 版本
   - OTP 版本

2. **打印到控制台**：
   - 格式化显示所有收集到的信息

3. **保存到文件**：
   - 生成一个随机命名的 `.ex` 文件（格式：`compilation_info_[随机字符串].ex`）
   - 将编译时信息以 Elixir 代码格式保存到文件中
   - 文件保存在系统临时目录中

## 代码实现

```elixir
defmodule CompilerInfo do
  defmacro print_compilation_info do
    quote do
      # 获取当前时间戳
      timestamp = DateTime.utc_now()
      
      # 获取当前文件和行号
      file = __ENV__.file
      line = __ENV__.line
      
      # 获取模块名
      module = __ENV__.module
      
      # 获取函数名（如果在函数内）
      function = case __ENV__.function do
        {func_name, arity} -> "#{func_name}/#{arity}"
        nil -> "N/A"
      end
      
      # 创建编译时信息
      info = %{
        timestamp: timestamp,
        file: file,
        line: line,
        module: module,
        function: function,
        node: Node.self(),
        elixir_version: System.version(),
        otp_version: System.otp_release()
      }
      
      # 打印到控制台
      IO.puts("=== 编译时信息 ===")
      IO.puts("时间戳: #{DateTime.to_iso8601(info.timestamp)}")
      IO.puts("文件: #{info.file}")
      IO.puts("行号: #{info.line}")
      IO.puts("模块: #{inspect(info.module)}")
      IO.puts("函数: #{info.function}")
      IO.puts("节点: #{info.node}")
      IO.puts("Elixir版本: #{info.elixir_version}")
      IO.puts("OTP版本: #{info.otp_version}")
      IO.puts("==================")
      
      # 生成随机文件名
      random_name = :crypto.strong_rand_bytes(16) |> Base.encode16(case: :lower)
      filename = Path.join(System.tmp_dir() || ".", "compilation_info_#{random_name}.ex")
      
      # 将信息写入文件
      content = """
      # 编译时信息
      # 生成时间: #{DateTime.to_iso8601(info.timestamp)}
      # 源文件: #{info.file}
      # 源行号: #{info.line}
      # 模块: #{inspect(info.module)}
      # 函数: #{info.function}
      # 节点: #{info.node}
      # Elixir版本: #{info.elixir_version}
      # OTP版本: #{info.otp_version}
      
      compilation_info = %{
        timestamp: #{inspect(info.timestamp)},
        file: #{inspect(info.file)},
        line: #{info.line},
        module: #{inspect(info.module)},
        function: #{inspect(info.function)},
        node: #{inspect(info.node)},
        elixir_version: #{inspect(info.elixir_version)},
        otp_version: #{inspect(info.otp_version)}
      }
      
      # 编译时信息结束
      """
      
      File.write!(filename, content)
      IO.puts("编译时信息已保存到: #{filename}")
      
      # 返回一个简单的值，这样宏可以被使用在表达式中
      quote do
        unquote(Macro.escape(info))
      end
    end
  end
end
```

## 使用示例

```elixir
# 引入我们定义的宏
defmodule ExampleModule do
  require CompilerInfo

  # 使用宏打印编译时信息
  CompilerInfo.print_compilation_info()

  def example_function do
    # 在函数内部使用宏
    CompilerInfo.print_compilation_info()
    :ok
  end

  def another_function do
    # 再次使用宏
    info = CompilerInfo.print_compilation_info()
    IO.inspect(info, label: "Returned compilation info")
  end
end

# 在模块外部也使用宏
CompilerInfo.print_compilation_info()
```

## 输出示例

当宏执行时，它会在控制台输出类似以下内容：

```
=== 编译时信息 ===
时间戳: 2023-10-21T10:30:45Z
文件: /path/to/your/file.ex
行号: 10
模块: ExampleModule
函数: example_function/0
节点: nonode@nohost
Elixir版本: 1.15.0
OTP版本: 26.0
==================
编译时信息已保存到: /tmp/compilation_info_a1b2c3d4e5f6.ex
```

同时，它会创建一个包含编译时信息的 `.ex` 文件。

## 特点

- **编译时执行**：宏在编译时运行，而不是运行时
- **随机文件名**：使用加密安全的随机数生成器创建唯一的文件名
- **信息丰富**：收集多种编译环境信息
- **易于使用**：只需简单调用宏即可使用
- **返回值**：宏返回包含信息的结构，可以在代码中进一步使用