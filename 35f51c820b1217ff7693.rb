# Ruby script using block to iterate array

# Create an array
arr = ['apple', 'banana', 'cherry', 'date', 42, 3.14]

# Using each block to iterate and print elements
puts 'Iterating through array using block:'
arr.each do |element|
  puts element
end

# Using map with block
puts '
Using map with block:'
squared = [1, 2, 3, 4].map { |x| x * x }
puts squared
