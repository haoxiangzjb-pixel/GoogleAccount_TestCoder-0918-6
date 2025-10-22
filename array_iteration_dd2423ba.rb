#!/usr/bin/env ruby

# Define an array of elements
array = [1, 2, 3, 4, 5, "hello", "world", 10, 20, "ruby"]

puts "Iterating through array using each block:"
array.each do |element|
  puts element
end

puts "\nIterating through array using map block:"
doubled_numbers = array.select { |item| item.is_a?(Numeric) }.map { |num| num * 2 }
puts "Doubled numbers from the array: #{doubled_numbers}"

puts "\nIterating with index using each_with_index block:"
array.each_with_index do |element, index|
  puts "Index: #{index}, Element: #{element}"
end