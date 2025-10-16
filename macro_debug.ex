defmodule MacroDebug do
  defmacro print_compile_time_info(message) do
    compile_time = DateTime.utc_now()
    compile_time_str = DateTime.to_string(compile_time)
    file_name = generate_random_filename()

    # Create the content to save
    content = """
    # Compile Time Info
    # Generated at: #{compile_time_str}
    # Message: #{inspect(message)}

    # This file was generated during compilation
    """

    # Write the content to the file
    File.write!(file_name, content)

    quote do
      IO.puts("Compile time: #{unquote(compile_time_str)}")
      IO.puts("Message: #{unquote(message)}")
      IO.puts("Info saved to: #{unquote(file_name)}")
    end
  end

  defp generate_random_filename do
    # Generate a random filename with .ex extension
    random_part = :crypto.strong_rand_bytes(8) |> Base.encode16(case: :lower)
    filename = "compile_info_#{random_part}.ex"
    Path.join(System.tmp_dir!(), filename)
  end
end

# Example usage:
defmodule TestModule do
  require MacroDebug

  MacroDebug.print_compile_time_info("Example compile time message")
end