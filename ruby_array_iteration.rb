#!/usr/bin/env ruby

# 创建一个示例数组
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# 使用each块遍历数组并打印每个元素
puts "使用each块遍历数组:"
array.each do |element|
  puts element
end

puts "\n使用each_with_index块遍历数组（带索引）:"
array.each_with_index do |element, index|
  puts "索引 #{index}: #{element}"
end

# 另一种使用块的方式 - map（虽然这里只是打印，但展示不同的块用法）
puts "\n使用map块遍历数组:"
result = array.map do |element|
  puts "处理元素: #{element}"
  element
end