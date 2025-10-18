#!/usr/bin/env ruby

# Create an array of elements
array = ['apple', 'banana', 'cherry', 'date', 'elderberry']

# Using each block to iterate through the array and print elements
puts "Using each block:"
array.each do |element|
  puts element
end

puts "\nUsing map block:"
# Using map block to transform and print elements
array.map { |element| puts "Element: #{element}" }

puts "\nUsing select block to filter and print:"
# Using select block to filter and print elements with length > 5
long_elements = array.select { |element| element.length > 5 }
long_elements.each { |element| puts element }