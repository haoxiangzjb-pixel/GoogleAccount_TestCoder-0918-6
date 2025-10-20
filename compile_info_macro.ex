defmodule CompileInfoMacro do
  @moduledoc """
  A module that defines a macro to print compile-time information
  and save it to a randomly named .ex file.
  """

  defmacro print_compile_info(module_name) do
    # Get compile-time information
    file = __CALLER__.file
    line = __CALLER__.line
    module = module_name
    timestamp = DateTime.utc_now() |> DateTime.to_string()
    
    # Generate random filename
    random_name = 
      :crypto.strong_rand_bytes(10) 
      |> Base.encode16(case: :lower)
      |> Kernel.<>(".ex")
    
    # Compile-time information to save
    info = %{
      module: module,
      file: file,
      line: line,
      timestamp: timestamp,
      random_file_name: random_name
    }
    
    # Print compile-time information
    IO.puts("Compile-time information:")
    IO.puts("Module: #{inspect(module)}")
    IO.puts("File: #{file}")
    IO.puts("Line: #{line}")
    IO.puts("Timestamp: #{timestamp}")
    IO.puts("Random file name: #{random_name}")
    
    # Create content for the random file
    content = """
    # Compile-time information saved at #{timestamp}
    # Generated for module: #{inspect(module)}
    
    defmodule CompileInfo do
      def get_info do
        #{inspect(info)}
      end
      
      def info, do: #{inspect(info)}
    end
    """
    
    # Write to randomly named file
    File.write(random_name, content)
    IO.puts("Compile-time information saved to #{random_name}")
    
    # Return nil as the macro's runtime value
    quote do
      unquote(Macro.escape(info))
    end
  end
end