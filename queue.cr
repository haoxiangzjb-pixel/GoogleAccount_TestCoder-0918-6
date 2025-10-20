# A simple queue implementation in Crystal
class CrystalQueue
  def initialize
    @queue = [] of Int32 | String | Float64 # Can hold different types of elements
  end

  # Add an element to the back of the queue
  def enqueue(element)
    @queue << element
  end

  # Remove and return the front element of the queue
  def dequeue
    if @queue.empty?
      raise "Queue is empty"
    else
      @queue.shift
    end
  end

  # Return the front element without removing it
  def peek
    if @queue.empty?
      raise "Queue is empty"
    else
      @queue.first
    end
  end

  # Check if the queue is empty
  def empty?
    @queue.empty?
  end

  # Return the size of the queue
  def size
    @queue.size
  end

  # Display the queue contents
  def display
    puts "Queue: [#{@queue.join(', ')}]"
  end
end

# Example usage:
# queue = CrystalQueue.new
# queue.enqueue(1)
# queue.enqueue(2)
# queue.enqueue(3)
# queue.display # Output: Queue: [1, 2, 3]
# puts queue.dequeue # Output: 1
# puts queue.peek # Output: 2
# puts queue.size # Output: 2