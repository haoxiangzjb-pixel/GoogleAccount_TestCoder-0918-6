# Create a sample matrix
A = [1 2 3; 4 5 6; 7 8 9]

println("Original Matrix A:")
display(A)

# Transpose the matrix
A_transpose = transpose(A)  # or A'

println("\nTransposed Matrix A':")
display(A_transpose)

# Another example with a non-square matrix
B = [1 2 3 4; 5 6 7 8]

println("\nOriginal Matrix B:")
display(B)

B_transpose = B'  # Using ' operator for transpose

println("\nTransposed Matrix B':")
display(B_transpose)

# Example with floating point numbers
C = [1.5 2.7; 3.9 4.1; 5.3 6.8]

println("\nOriginal Matrix C (Floats):")
display(C)

C_transpose = transpose(C)

println("\nTransposed Matrix C':")
display(C_transpose)