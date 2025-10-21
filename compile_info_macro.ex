defmodule CompileInfoMacro do
  @moduledoc """
  定义一个宏用于在编译时打印信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_time_info(info) do
    # 获取当前时间戳作为随机命名的一部分
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(10000)
    filename = "compile_info_#{timestamp}_#{random_suffix}.ex"
    
    # 准备要保存的信息
    compile_info = %{
      file: __CALLER__.file,
      line: __CALLER__.line,
      module: __CALLER__.module,
      info: info,
      compile_time: DateTime.utc_now()
    }
    
    # 将信息转换为Elixir代码格式并写入文件
    content = """
    # 编译时信息 - #{DateTime.to_iso8601(compile_info.compile_time)}
    %{
      file: #{inspect(compile_info.file)},
      line: #{inspect(compile_info.line)},
      module: #{inspect(compile_info.module)},
      info: #{inspect(compile_info.info)},
      compile_time: #{inspect(compile_info.compile_time)}
    }
    """
    
    File.write(filename, content)
    IO.puts("编译时信息已保存到文件: #{filename}")
    IO.inspect(compile_info, label: "编译时信息")
    
    quote do
      unquote(Macro.escape(compile_info))
    end
  end
end

# 使用示例
defmodule TestModule do
  require CompileInfoMacro
  
  # 使用宏来打印和保存编译时信息
  compile_data = CompileInfoMacro.print_compile_time_info("这是测试信息")
  
  def get_compile_data do
    unquote(Macro.escape(compile_data))
  end
end