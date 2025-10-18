# Elixir Compile-Time Information Macro

This project demonstrates an Elixir macro that prints compile-time information and saves it to a randomly named `.ex` file.

## Elixir Implementation

The main file `macro_with_compile_info.ex` contains:

1. A `CompileInfoMacro` module with a macro `print_and_save_compile_info`
2. The macro captures compile-time information using `__CALLER__`
3. It generates a random filename and saves the information to that file
4. An example module demonstrating the usage

### Features of the Elixir Macro:

- Captures file, line, module, and function information at compile time
- Records timestamp and node information
- Generates a random filename using cryptographic random functions
- Prints the information to the console at compile time
- Saves the information to a randomly named `.ex` file

## How the Elixir Macro Works:

In Elixir, macros are expanded at compile time. The `__CALLER__` special form provides access to the context where the macro is invoked, including:

- `__CALLER__.file` - The file where the macro is called
- `__CALLER__.line` - The line number where the macro is called
- `__CALLER__.module` - The module where the macro is called
- `__CALLER__.function` - The function where the macro is called

The macro uses these values to capture compile-time information and saves it to a randomly named file.

## Python Demonstration

Since Elixir is not available in this environment, I've included a Python script that demonstrates similar functionality. While Python doesn't have macros in the same sense as Elixir, the script demonstrates the concept of capturing execution-time information and saving it to a randomly named file.