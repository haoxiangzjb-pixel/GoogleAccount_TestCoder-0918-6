# Elixir Compile-Time Info Macro

This project demonstrates an Elixir macro that prints compile-time information and saves it to a randomly named `.ex` file.

## Overview

The `MacroDebug` module defines a macro `print_compile_time_info/1` that:

1. Captures the current time at compile-time
2. Generates a random filename with `.ex` extension
3. Saves the compile-time information to the file
4. Prints the information to the console during compilation

## Usage

```elixir
defmodule TestModule do
  require MacroDebug

  MacroDebug.print_compile_time_info("Your message here")
end
```

## How It Works

- The macro executes at compile time when the module is being compiled
- It captures the exact moment of compilation
- The information is saved to a temporary file with a random name in the system's temp directory
- The file contains the compile time and the message passed to the macro

## Example Output

When you run the code, you'll see output like:

```
Compile time: 2025-10-16 06:46:33.932093Z
Message: Example compile time message
Info saved to: /tmp/compile_info_93c83b31a9cb9b7f.ex
```

And the generated file will contain:

```
# Compile Time Info
# Generated at: 2025-10-16 06:46:33.932093Z
# Message: "Example compile time message"

# This file was generated during compilation
```