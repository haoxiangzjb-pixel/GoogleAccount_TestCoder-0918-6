defmodule Greeting do
  @moduledoc """
  A module that provides greeting functions.
  """

  @doc """
  Returns a greeting message.
  """
  def hello(name) do
    "Hello, #{name}!"
  end

  @doc """
  Returns a generic greeting message.
  """
  def hello do
    "Hello, World!"
  end
end