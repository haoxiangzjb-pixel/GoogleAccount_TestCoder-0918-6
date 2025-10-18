# Create a sample matrix
matrix = [1 2 3; 4 5 6; 7 8 9]

println("Original Matrix:")
display(matrix)
println()

# Perform transpose operation
transposed_matrix = transpose(matrix)

println("Transposed Matrix:")
display(transposed_matrix)
println()

# Alternative way to transpose using '
transposed_matrix_alt = matrix'

println("Transposed Matrix (using ' operator):")
display(transposed_matrix_alt)
