# 创建一个3x4的矩阵
matrix = [1 2 3 4; 
          5 6 7 8; 
          9 10 11 12]

println("原始矩阵:")
println(matrix)

# 转置矩阵
transposed_matrix = transpose(matrix)

println("\n转置后的矩阵:")
println(transposed_matrix)

# 验证维度
println("\n原始矩阵维度: ", size(matrix))
println("转置后矩阵维度: ", size(transposed_matrix))
