#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

puts "Original array: #{array}"

puts "\nUsing .each block to iterate through array:"
array.each do |element|
  puts "Element: #{element}"
end

puts "\nUsing .each with a one-line block:"
array.each { |element| puts "Item: #{element}" }

puts "\nUsing .map to transform elements with a block:"
squared_numbers = array.select { |item| item.is_a?(Numeric) }.map { |num| num * num }
puts "Squared numbers from the array: #{squared_numbers}"

puts "\nUsing .select to filter elements with a block:"
strings_only = array.select { |item| item.is_a?(String) }
puts "Strings only: #{strings_only}"