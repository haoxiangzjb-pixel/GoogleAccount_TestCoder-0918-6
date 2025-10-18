# Function to generate a random string for filename
function generate_random_filename()
    chars = "abcdefghijklmnopqrstuvwxyz0123456789"
    filename = "matrix_"
    for i in 1:10  # Generate 10 random characters
        filename *= string(chars[rand(1:length(chars))])
    end
    return filename * ".jl"
end

# Generate random filename
random_filename = generate_random_filename()

# Create the matrix transpose code content
matrix_transpose_code = raw"""
# Create a sample matrix
matrix = [1 2 3; 4 5 6; 7 8 9]

println("Original matrix:")
display(matrix)

# Transpose the matrix
transposed_matrix = transpose(matrix)

println("\nTransposed matrix:")
display(transposed_matrix)

# Alternative syntax for transpose
transposed_matrix_alt = matrix'

println("\nTransposed matrix (using ' operator):")
display(transposed_matrix_alt)
"""

# Write the code to the randomly named file
write(random_filename, matrix_transpose_code)

println("Matrix transpose script saved to: ", random_filename)

# Optionally, run the generated script
println("\nRunning the generated script:")
include(random_filename)