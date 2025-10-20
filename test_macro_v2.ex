defmodule TestModuleV2 do
  require CompileInfoMacro

  # Using the macro to print compile-time info and save to random file
  CompileInfoMacro.print_compile_info(TestModuleV2)
  
  def test_function do
    :ok
  end
end