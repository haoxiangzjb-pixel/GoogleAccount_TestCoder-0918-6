# Ruby script using blocks to iterate through an array

# Define an array
my_array = ['apple', 'banana', 'cherry', 'date', 'elderberry']

# Use each block to iterate through the array and print elements
puts 'Using each block to iterate through the array:'
my_array.each do |element|
  puts element
end

# Alternative syntax with curly braces
puts "\nUsing each block with curly braces:"
my_array.each { |element| puts element }

# Using map to transform and print
puts "\nUsing map block to transform and print:"
my_array.map { |element| puts "Element: #{element}" }

# Using select to filter and print
even_numbers = (1..10).select { |num| num.even? }
puts "\nEven numbers from 1 to 10:"
even_numbers.each { |num| puts num }