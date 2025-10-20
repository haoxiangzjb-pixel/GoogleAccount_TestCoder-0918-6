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