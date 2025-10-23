defmodule CompilerInfo do
  @moduledoc """
  定义一个宏来打印编译时信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_time_info do
    # 获取当前时间戳
    timestamp = DateTime.utc_now() |> DateTime.to_iso8601()
    
    # 获取编译时模块信息
    module = __CALLER__.module
    file = __CALLER__.file
    line = __CALLER__.line
    
    # 生成随机文件名
    random_suffix = :crypto.strong_rand_bytes(8) |> Base.encode16() |> String.downcase()
    filename = "compile_info_#{random_suffix}.ex"
    
    # 编译时信息
    info = %{
      module: module,
      file: file,
      line: line,
      compile_time: timestamp,
      random_file: filename
    }
    
    # 打印编译时信息
    IO.puts("Compiling module: #{inspect(module)}")
    IO.puts("File: #{file}")
    IO.puts("Line: #{line}")
    IO.puts("Compile time: #{timestamp}")
    IO.puts("Generated file: #{filename}")
    
    # 将信息保存到随机命名的文件中
    File.write!(filename, """
    # Compile-time information generated at #{timestamp}
    # Module: #{inspect(module)}
    # File: #{file}
    # Line: #{line}

    defmodule CompileInfo do
      def get_info do
        %{
          module: #{inspect(module)},
          file: #{inspect(file)},
          line: #{line},
          compile_time: "#{timestamp}",
          random_file: "#{filename}"
        }
      end
    end
    """)
    
    # 返回一个简单的值，宏在编译时执行
    quote do
      unquote(Macro.escape(info))
    end
  end
end

# 使用示例
defmodule TestModule do
  require CompilerInfo
  
  # 使用宏
  @compile_info CompilerInfo.print_compile_time_info()
  
  def get_compilation_info do
    @compile_info
  end
end