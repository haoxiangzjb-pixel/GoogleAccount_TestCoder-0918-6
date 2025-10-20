# Crystal class for managing a queue
class CrystalQueue(T)
  def initialize
    @queue = Array(T).new
  end

  # Add an element to the back of the queue
  def enqueue(element : T)
    @queue.push(element)
  end

  # Remove and return the front element of the queue
  def dequeue : T?
    @queue.shift
  end

  # Check if the queue is empty
  def empty? : Bool
    @queue.empty?
  end

  # Get the number of elements in the queue
  def size : Int32
    @queue.size
  end

  # Peek at the front element without removing it
  def peek : T?
    @queue.first?
  end

  # Clear all elements from the queue
  def clear : Nil
    @queue.clear
  end
end

# Example usage:
# queue = CrystalQueue(String).new
# queue.enqueue("first")
# queue.enqueue("second")
# puts queue.dequeue # => "first"
# puts queue.size    # => 1