defmodule CompileTimeInfo do
  @moduledoc """
  一个宏模块，用于在编译时打印信息并保存到随机命名的.ex文件中
  """

  defmacro print_and_save(info \\ "") do
    # 获取编译时的时间戳
    compile_time = DateTime.utc_now() |> DateTime.to_iso8601()
    
    # 生成随机文件名
    random_suffix = :crypto.strong_rand_bytes(8) |> Base.encode16(case: :lower)
    filename = "compile_info_#{random_suffix}.ex"
    
    # 构建要保存的内容
    content = """
    # 编译时信息
    # 文件: #{__CALLER__.file}
    # 行号: #{__CALLER__.line}
    # 模块: #{inspect(__CALLER__.module)}
    # 编译时间: #{compile_time}
    # 传入信息: #{info}
    
    {:ok, "#{filename}"}
    """
    
    # 在编译时执行写入文件操作
    File.write!(filename, content)
    
    # 打印编译时信息
    IO.puts("========================================")
    IO.puts("编译时信息:")
    IO.puts("  文件: #{__CALLER__.file}")
    IO.puts("  行号: #{__CALLER__.line}")
    IO.puts("  模块: #{inspect(__CALLER__.module)}")
    IO.puts("  编译时间: #{compile_time}")
    IO.puts("  传入信息: #{info}")
    IO.puts("  已保存到: #{filename}")
    IO.puts("========================================")
    
    # 返回 AST，让宏在运行时也返回文件名
    quote do
      {:ok, unquote(filename)}
    end
  end
end
