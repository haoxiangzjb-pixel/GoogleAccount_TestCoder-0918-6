# Julia script to create a matrix and perform transpose operation

# Create a 3x3 matrix
A = [1 2 3; 4 5 6; 7 8 9]

println("Original matrix A:")
display(A)

println()

# Perform transpose operation
At = transpose(A)

println("Transposed matrix A':")
display(At)

# Another example with a different matrix
B = [1 2; 3 4; 5 6]
println("\nOriginal matrix B:")
display(B)

Bt = transpose(B)
println("\nTransposed matrix B':")
display(Bt)
