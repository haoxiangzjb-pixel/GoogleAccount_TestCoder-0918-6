# Julia script for basic array operations
using Statistics

# Function to calculate sum of array elements
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of array elements
function calculate_mean(arr)
    return mean(arr)
end

# Function to calculate maximum value in array
function find_maximum(arr)
    return maximum(arr)
end

# Function to calculate minimum value in array
function find_minimum(arr)
    return minimum(arr)
end

# Function to calculate standard deviation
function calculate_std(arr)
    return std(arr)
end

# Example usage
println("Basic Array Operations in Julia")

# Create a sample array
sample_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
println("Sample array: ", sample_array)

# Perform operations
println("Sum: ", calculate_sum(sample_array))
println("Mean: ", calculate_mean(sample_array))
println("Maximum: ", find_maximum(sample_array))
println("Minimum: ", find_minimum(sample_array))
println("Standard Deviation: ", calculate_std(sample_array))

# Another example with different numbers
println("\nAnother example:")
random_array = [5.5, 12.3, 8.7, 15.2, 3.9]
println("Random array: ", random_array)
println("Sum: ", calculate_sum(random_array))
println("Mean: ", calculate_mean(random_array))
println("Maximum: ", find_maximum(random_array))
println("Minimum: ", find_minimum(random_array))
println("Standard Deviation: ", calculate_std(random_array))