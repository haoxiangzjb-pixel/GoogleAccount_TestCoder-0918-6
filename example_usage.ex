# Example of how to use the MacroDebug module

# First, import the module containing the macro
defmodule MyApp do
  require MacroDebug

  # Use the macro to print compile-time information
  MacroDebug.print_compile_time_info("Compiling MyApp module")

  # You can use it multiple times with different messages
  def hello do
    MacroDebug.print_compile_time_info("Compiling hello function")
    "Hello, World!"
  end
end