# Julia script for basic array operations
# This script demonstrates sum and mean operations on arrays

# Create a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
sum_result = sum(arr)
println("Sum of array elements: ", sum_result)

# Calculate the mean of the array
mean_result = sum(arr) / length(arr)  # Manual calculation
println("Mean of array elements (manual): ", mean_result)

# Using built-in mean function (requires Statistics package)
using Statistics
mean_builtin = mean(arr)
println("Mean of array elements (built-in): ", mean_builtin)

# Additional array operations
println("Length of array: ", length(arr))
println("Maximum value: ", maximum(arr))
println("Minimum value: ", minimum(arr))

# Create a 2D array example
matrix = [1 2 3; 4 5 6; 7 8 9]
println("2D Array: ")
display(matrix)

# Sum of 2D array
matrix_sum = sum(matrix)
println("Sum of 2D array elements: ", matrix_sum)

# Mean of 2D array
matrix_mean = mean(matrix)
println("Mean of 2D array elements: ", matrix_mean)

# Sum along specific dimensions
println("Sum along columns (dimension 1): ", sum(matrix, dims=1))
println("Sum along rows (dimension 2): ", sum(matrix, dims=2))