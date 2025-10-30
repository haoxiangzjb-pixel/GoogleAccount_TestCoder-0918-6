#!/usr/bin/env ruby

require 'securerandom'

# 生成随机文件名
random_filename = '/workspace/' + SecureRandom.hex(8) + '.rb'

# Ruby代码内容
content = <<~'RUBY'
  #!/usr/bin/env ruby

  # 定义一个数组
  array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

  # 使用each块遍历数组并打印每个元素
  puts "遍历数组并打印每个元素："
  array.each do |element|
    puts element
  end

  puts "\\n使用另一种语法遍历数组："
  # 也可以使用花括号语法
  array.each { |element| puts "元素: \#{element}" }
RUBY

# 写入文件
File.write(random_filename, content)
puts "已创建随机命名的Ruby文件: #{random_filename}"