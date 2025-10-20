# Julia script for comprehensive matrix operations

# Create a 3x3 matrix
matrix = [1 2 3; 4 5 6; 7 8 9]

println("Original matrix:")
display(matrix)
println()

# Perform transpose operation
transposed_matrix = transpose(matrix)

println("Transposed matrix:")
display(transposed_matrix)
println()

# Create a random 3x3 matrix
random_matrix = rand(3, 3)

println("Random 3x3 matrix:")
display(random_matrix)
println()

# Transpose the random matrix
random_transposed = random_matrix'

println("Transposed random matrix:")
display(random_transposed)
println()

# Create a 2x3 matrix
rect_matrix = [1 2 3; 4 5 6]

println("2x3 rectangular matrix:")
display(rect_matrix)
println()

# Transpose the rectangular matrix
rect_transposed = transpose(rect_matrix)

println("Transposed 2x3 matrix (3x2):")
display(rect_transposed)
println()
