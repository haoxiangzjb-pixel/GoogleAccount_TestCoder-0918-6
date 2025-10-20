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