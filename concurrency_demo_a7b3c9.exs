#!/usr/bin/env elixir

defmodule ConcurrencyDemo do
  @moduledoc """
  Demonstrates Elixir's concurrency capabilities using processes.
  """

  def start do
    IO.puts("Starting Elixir concurrency demonstration...")
    
    # Create multiple processes that run concurrently
    processes = for n <- 1..5 do
      # Spawn a new process that will send its result to the current process
      spawn_link(fn -> worker(n) end)
    end
    
    # Wait for all processes to complete and collect results
    results = for _ <- 1..5 do
      receive do
        {:result, value} -> value
      end
    end
    
    IO.puts("Results from concurrent processes: #{inspect(results)}")
    
    # Demonstrate message passing between processes
    IO.puts("\nDemonstrating message passing:")
    pid = spawn(ConcurrencyDemo, :message_receiver, [])
    
    send(pid, {:message, "Hello from main process!"})
    send(pid, {:calculate, 10, 20})
    send(pid, :stop)
    
    # Example of using Task module for easier process management
    IO.puts("\nUsing Task module for concurrent operations:")
    tasks = [
      Task.async(fn -> expensive_operation(1, 1000) end),
      Task.async(fn -> expensive_operation(2, 1500) end),
      Task.async(fn -> expensive_operation(3, 800) end)
    ]
    
    task_results = Task.await_many(tasks, 5000)
    IO.puts("Task results: #{inspect(task_results)}")
  end
  
  # Worker function that runs in a separate process
  defp worker(id) do
    # Simulate some work with random delay
    :timer.sleep(:rand.uniform(1000))
    result = id * id
    send(self(), {:result, result})
  end
  
  # Function that receives messages from other processes
  def message_receiver do
    receive do
      {:message, text} ->
        IO.puts("Received message: #{text}")
        message_receiver()
      {:calculate, a, b} ->
        result = a + b
        IO.puts("Calculated #{a} + #{b} = #{result}")
        message_receiver()
      :stop ->
        IO.puts("Stopping message receiver")
    end
  end
  
  # Simulate an expensive operation
  defp expensive_operation(id, delay) do
    IO.puts("Task #{id} starting...")
    :timer.sleep(delay)
    result = id * 100
    IO.puts("Task #{id} completed with result: #{result}")
    result
  end
end

# Run the demonstration
ConcurrencyDemo.start()