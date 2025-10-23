defmodule CompileInfo do
  @moduledoc """
  模块包含一个宏，用于在编译时打印信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_info(msg) do
    quote do
      # 生成随机文件名
      random_name = 
        16 
        |> :crypto.strong_rand_bytes()
        |> Base.encode16(case: :lower)
        |> Kernel.<>(".ex")
      
      # 获取编译时信息
      file = __ENV__.file
      module = __ENV__.module
      function = __ENV__.function
      line = __ENV__.line
      message = unquote(msg)
      timestamp = DateTime.utc_now()
      
      # 格式化信息
      info_string = """
      # 编译时信息
      File: #{inspect(file)}
      Module: #{inspect(module)}
      Function: #{inspect(function)}
      Line: #{line}
      Message: #{inspect(message)}
      Timestamp: #{inspect(timestamp)}
      """
      
      # 保存到随机命名的文件
      file_path = Path.join(File.cwd!(), random_name)
      File.write!(file_path, info_string)
      
      # 在编译时打印信息
      IO.puts("编译时信息已保存到: #{file_path}")
      IO.puts(info_string)
      
      # 返回原始消息
      unquote(msg)
    end
  end
end

# 使用示例
defmodule TestModule do
  require CompileInfo

  def test_function do
    CompileInfo.print_compile_info("这是一个测试信息")
    :ok
  end
end