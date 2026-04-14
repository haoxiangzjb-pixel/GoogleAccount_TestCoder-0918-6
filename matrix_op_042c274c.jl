# 创建矩阵并进行转置操作

# 创建一个 3x4 的矩阵
A = [1 2 3 4;
     5 6 7 8;
     9 10 11 12]

println("原始矩阵 A (3x4):")
display(A)

# 进行转置操作
A_transpose = transpose(A)

println("\n转置后的矩阵 A' (4x3):")
display(A_transpose)

# 也可以使用 adjoint 或者 ' 运算符
println("\n使用 ' 运算符转置:")
display(A')

# 如果需要实际的矩阵副本（而不是视图），可以使用 collect
A_transpose_copy = collect(transpose(A))
println("\n转置矩阵的副本:")
display(A_transpose_copy)
