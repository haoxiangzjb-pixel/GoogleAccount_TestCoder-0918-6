# 创建一个3x4的矩阵
A = [1 2 3 4; 
     5 6 7 8; 
     9 10 11 12]

println("原始矩阵 A:")
display(A)
println("维度: ", size(A))

# 进行转置操作
A_transpose = transpose(A)

println("\n转置后的矩阵 A':")
display(A_transpose)
println("维度: ", size(A_transpose))

# 如果需要实际数组形式的转置（而不是视图），可以使用 permutedims
A_transpose_array = permutedims(A)
println("\n实际数组形式的转置:")
display(A_transpose_array)
