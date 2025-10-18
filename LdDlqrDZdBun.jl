# Julia script for basic array operations
# This script demonstrates sum and mean calculations on arrays

# Create a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
array_sum = sum(arr)
println("Sum of array elements: ", array_sum)

# Calculate the mean of the array
array_mean = mean(arr)
println("Mean of array elements: ", array_mean)

# Additional examples with different arrays
println("\n--- Additional Examples ---")

# Array with floating point numbers
float_arr = [1.5, 2.7, 3.2, 4.8, 5.1]
println("Float array: ", float_arr)
println("Sum of float array: ", sum(float_arr))
println("Mean of float array: ", mean(float_arr))

# Two-dimensional array
matrix = [1 2 3; 4 5 6; 7 8 9]
println("\n2D Array (Matrix):")
println(matrix)
println("Sum of all elements in matrix: ", sum(matrix))
println("Mean of all elements in matrix: ", mean(matrix))

# Using random numbers
using Random
random_arr = rand(1:100, 10)  # 10 random integers between 1 and 100
println("\nRandom array: ", random_arr)
println("Sum of random array: ", sum(random_arr))
println("Mean of random array: ", mean(random_arr))