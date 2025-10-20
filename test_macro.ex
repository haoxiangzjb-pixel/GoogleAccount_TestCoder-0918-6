defmodule TestModule do
  require CompileInfoMacro

  # Using the macro to print compile-time info and save to random file
  CompileInfoMacro.print_compile_info(__MODULE__)
  
  def test_function do
    :ok
  end
end