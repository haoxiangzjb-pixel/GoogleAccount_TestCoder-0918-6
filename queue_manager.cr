class QueueManager
  def initialize
    @queue = [] of String
  end

  def enqueue(item : String)
    @queue << item
  end

  def dequeue : String?
    @queue.shift
  end

  def peek : String?
    @queue.first?
  end

  def size : Int32
    @queue.size
  end

  def empty? : Bool
    @queue.empty?
  end

  def display
    puts "Current queue: #{@queue}"
  end
end

# Example usage:
# queue = QueueManager.new
# queue.enqueue("First item")
# queue.enqueue("Second item")
# queue.display
# puts "Dequeued: #{queue.dequeue}"
# queue.display