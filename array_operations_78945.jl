# Julia script for basic array operations

# Define an example array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
array_sum = sum(arr)
println("Sum of array elements: ", array_sum)

# Calculate the mean of the array
array_mean = mean(arr)
println("Mean of array elements: ", array_mean)

# Additional operations
array_length = length(arr)
println("Length of array: ", array_length)

array_max = maximum(arr)
println("Maximum value in array: ", array_max)

array_min = minimum(arr)
println("Minimum value in array: ", array_min)

# Calculate standard deviation
array_std = std(arr)
println("Standard deviation: ", array_std)

# Calculate variance
array_var = var(arr)
println("Variance: ", array_var)

# Create another array for more operations
arr2 = [2, 4, 6, 8, 10]

println("\nSecond array: ", arr2)

# Element-wise addition
sum_arrays = arr[1:length(arr2)] .+ arr2
println("Element-wise addition (first 5 elements of first array + second array): ", sum_arrays)

# Dot product
if length(arr) >= length(arr2)
    dot_product = dot(arr[1:length(arr2)], arr2)
    println("Dot product: ", dot_product)
end