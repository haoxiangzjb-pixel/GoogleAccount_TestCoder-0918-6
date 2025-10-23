# Compile-time information generated at 2025-10-23T16:24:16.388301Z
# Module: TestModule
# File: /workspace/compiler_info_macro.ex
# Line: 61

defmodule CompileInfo do
  def get_info do
    unquote(Macro.escape(info))
  end
end
