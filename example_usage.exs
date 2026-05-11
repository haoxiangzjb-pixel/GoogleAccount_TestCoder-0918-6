# 示例：使用 CompileTimeInfo 宏

# 编译时加载宏定义
Code.require_file("compile_time_info.ex", __DIR__)

defmodule Example do
  use Kernel
  
  import CompileTimeInfo
  
  # 调用宏，打印编译时信息并保存到随机命名的文件
  print_and_save("这是一个测试消息")
  
  def hello do
    "Hello from Example module!"
  end
end

# 运行示例
IO.puts(Example.hello())
