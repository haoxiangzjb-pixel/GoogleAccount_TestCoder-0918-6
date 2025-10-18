# Elixir Macro: Compile-Time Information Capture

## Overview

This project implements an Elixir macro that captures compile-time information and saves it to a randomly named `.ex` file. Since Elixir is not available in the current environment, the implementation is provided as source code, with a Python demonstration showing the same concept.

## Elixir Implementation

The file `macro_with_compile_info.ex` contains:

1. **CompileInfoMacro module**: Defines the main macro
2. **print_and_save_compile_info macro**: Captures and saves compile-time information
3. **ExampleModule**: Demonstrates usage of the macro

### Key Features

- Uses `__CALLER__` to capture compile-time context:
  - File path
  - Line number
  - Module name
  - Function name
- Generates a cryptographically random filename
- Prints information to console at compile time
- Saves information to a randomly named `.ex` file
- Includes timestamp and node information

### How Elixir Macros Work

In Elixir, macros are expanded at compile time, allowing them to capture information about where and how they are used. The `__CALLER__` special form provides access to the calling context, including file, line, module, and function information.

## Python Demonstration

The file `python_demo.py` demonstrates the same concept in Python:

- Captures runtime information (similar to Elixir's compile-time capture)
- Uses `inspect` module to get caller information
- Generates a random filename
- Saves information to a file with `.ex` extension
- Prints information to console

## Files in this Project

- `macro_with_compile_info.ex`: The Elixir implementation
- `python_demo.py`: Python demonstration of the same concept
- `compile_info_*.ex`: Randomly generated file with captured information
- `README.md`: Detailed documentation
- `SUMMARY.md`: This file

## Usage

In an Elixir environment, you would use the macro like this:

```elixir
defmodule MyModule do
  import CompileInfoMacro
  
  def my_function do
    print_and_save_compile_info
    # rest of function
  end
end
```

When compiled, this would print the compile-time information and save it to a randomly named `.ex` file.

## Output

The macro creates files with names in the format `compile_info_XXXXXXXXXXXX.ex` where X represents random characters. The content includes:

- Source file path
- Line number where macro was called
- Module name
- Function name
- Timestamp
- Additional environment information