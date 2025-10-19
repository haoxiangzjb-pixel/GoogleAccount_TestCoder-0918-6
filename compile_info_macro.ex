defmodule CompileInfoMacro do
  @moduledoc """
  定义一个宏来打印编译时信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_info(module_name \\ nil) do
    # 获取当前时间戳作为随机标识
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(10000)
    
    # 生成随机文件名
    filename = "compile_info_#{timestamp}_#{random_suffix}.ex"
    
    # 收集编译时信息
    compile_info = %{
      module: module_name || __CALLER__.module,
      file: __CALLER__.file,
      line: __CALLER__.line,
      function: __CALLER__.function,
      timestamp: timestamp,
      node: Node.self(),
      elixir_version: System.version(),
      otp_version: System.otp_release()
    }
    
    # 将信息保存到文件
    File.write(filename, inspect(compile_info, pretty: true))
    
    # 打印信息到控制台
    quote do
      compile_info = unquote(Macro.escape(compile_info))
      IO.puts("编译时信息:")
      IO.inspect(compile_info)
      IO.puts("编译时信息已保存到文件: #{unquote(filename)}")
    end
  end
end

# 示例使用
defmodule ExampleModule do
  require CompileInfoMacro
  
  # 调用宏来打印编译时信息
  CompileInfoMacro.print_compile_info(__MODULE__)
  
  def hello do
    "Hello, World!"
  end
end