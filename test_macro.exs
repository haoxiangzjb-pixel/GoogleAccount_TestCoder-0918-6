# 导入宏定义
Code.require_file("print_compile_info.ex")

# 使用宏
defmodule TestModule do
  require CompileInfo

  def test_function do
    CompileInfo.print_compile_info("这是一个测试信息")
    :ok
  end
end

# 调用函数以触发宏执行
TestModule.test_function()