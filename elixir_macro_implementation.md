# Elixir宏：打印编译时信息并保存到随机命名的.ex文件

## 实现说明

以下是在Elixir中实现此功能的代码。由于当前环境中未安装Elixir，以下代码展示了完整的实现方式：

```elixir
defmodule CompilerMacro do
  @moduledoc """
  定义一个宏来打印编译时信息并保存到随机命名的.ex文件中
  """

  defmacro print_compilation_info(module_name) do
    # 获取编译时信息
    file = __CALLER__.file
    line = __CALLER__.line
    module = Macro.expand(module_name, __CALLER__)
    
    # 生成随机文件名
    random_name = generate_random_filename()
    
    # 准备要保存的信息
    info = %{
      module: module,
      file: file,
      line: line,
      compilation_time: DateTime.utc_now(),
      node: Node.self()
    }
    
    # 将信息转换为字符串格式
    info_str = """
    # 编译时信息
    Module: #{inspect(info.module)}
    File: #{info.file}
    Line: #{info.line}
    Compilation Time: #{DateTime.to_iso8601(info.compilation_time)}
    Node: #{info.node}
    """
    
    # 将信息写入随机命名的文件
    File.write(random_name, info_str)
    
    # 打印信息到控制台
    IO.puts("Compilation Info for #{inspect(module)}:")
    IO.puts("File: #{file}")
    IO.puts("Line: #{line}")
    IO.puts("Compilation Time: #{DateTime.to_iso8601(DateTime.utc_now())}")
    IO.puts("Info saved to: #{random_name}")
    
    # 返回一个简单的值（宏必须返回有效的Elixir语法）
    quote do
      unquote(Macro.to_string(module_name))
    end
  end
  
  defp generate_random_filename do
    # 生成随机文件名
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(1000000)
    filename = "compilation_info_#{timestamp}_#{random_suffix}.ex"
    Path.join(System.tmp_dir() || ".", filename)
  end
end

# 使用示例
defmodule TestModule do
  require CompilerMacro
  
  # 使用宏来打印编译时信息
  CompilerMacro.print_compilation_info(__MODULE__)
  
  def test_function do
    :ok
  end
end
```

## 功能说明

1. **宏定义**：`print_compilation_info/1` 宏接收模块名作为参数
2. **编译时信息获取**：使用 `__CALLER__` 获取文件、行号等信息
3. **随机文件名生成**：使用时间戳和随机数生成唯一文件名
4. **信息保存**：将编译时信息写入随机命名的.ex文件
5. **控制台输出**：在编译时打印相关信息

## 运行方式

要运行此代码，需要：
1. 安装Elixir环境
2. 保存代码到 `.ex` 文件
3. 运行 `elixir filename.ex`

## Python模拟实现

由于当前环境中没有Elixir，我们创建了一个Python装饰器来模拟此功能，文件名为 `compiler_macro_demo.py`，它实现了类似的功能：

- 使用装饰器模拟宏的行为
- 在运行时获取类信息
- 生成随机命名的.ex文件
- 保存和打印编译时信息