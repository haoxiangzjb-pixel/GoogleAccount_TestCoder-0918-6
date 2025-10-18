# Elixir Compile-Time Information Macro

This project demonstrates an Elixir macro that captures and prints compile-time information, then saves it to a randomly named `.ex` file.

## What the Macro Does

The `CompileInfoMacro` module defines a macro called `print_compile_info` that:

1. Captures compile-time information using `__CALLER__`:
   - Module name
   - File path
   - Line number
   - Function context
   - Current time
   - Node information
   - Elixir and OTP versions

2. Prints the information to the console during compilation

3. Saves the information to a randomly named `.ex` file using:
   - Random suffix generated with `:crypto.strong_rand_bytes/1`
   - Format: `compile_info_[random_suffix].ex`

## Files

- `compile_info_macro.ex`: Contains the macro definition and example usage
- `compile_info_[random_suffix].ex`: Generated file containing the compile-time information

## Example Output

When you run the macro, you'll see output like:
```
Compile-time information:
Module: TestModule
File: /workspace/compile_info_macro.ex
Line: 68
Function: {:test_function, 0}
Compile time: 2025-10-18 05:13:36.839512Z
Node: nonode@nohost
Elixir version: 1.14.0
OTP version: 25
Compile-time information saved to: compile_info_91915efd7beddfec.ex
```

The information is then saved in a structured format in the generated file.