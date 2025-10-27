# Julia程序：创建矩阵并进行转置操作

println("创建一个3x3矩阵:")
# 创建一个3x3的矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]
println(matrix)

println("\n原始矩阵的维度: ", size(matrix))

println("\n对矩阵进行转置操作:")
# 对矩阵进行转置
transposed_matrix = transpose(matrix)
# 或者可以使用 matrix' (prime operator)
# transposed_matrix = matrix'

println(transposed_matrix)
println("\n转置后矩阵的维度: ", size(transposed_matrix))

println("\n创建一个2x4矩阵:")
# 创建一个2x4的矩阵
matrix2 = [1 2 3 4; 5 6 7 8]
println(matrix2)

println("\n对2x4矩阵进行转置操作:")
transposed_matrix2 = matrix2'
println(transposed_matrix2)

println("\n验证转置操作: (A^T)^T = A")
original = [1 2 3; 4 5 6]
double_transpose = original''
println("原始矩阵:")
println(original)
println("双重转置后:")
println(double_transpose)
println("是否相等: ", original == double_transpose)