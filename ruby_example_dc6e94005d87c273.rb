# Parent class
class Animal
  def initialize(name)
    @name = name
  end

  def speak
    "#{@name} makes a sound"
  end

  def move
    "#{@name} is moving"
  end
end

# Child class that inherits from Animal
class Dog < Animal
  def initialize(name, breed)
    super(name)  # Call parent's initialize method
    @breed = breed
  end

  # Method overriding - overriding the parent's speak method
  def speak
    "#{@name} barks loudly!"
  end

  # Method overriding - overriding the parent's move method
  def move
    "#{@name} runs around excitedly"
  end

  def fetch
    "#{@name} fetches the ball"
  end
end

# Example usage
dog = Dog.new("Buddy", "Golden Retriever")
puts dog.speak  # Output: Buddy barks loudly!
puts dog.move   # Output: Buddy runs around excitedly
puts dog.fetch  # Output: Buddy fetches the ball