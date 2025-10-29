# Julia script for basic array operations

# Function to calculate sum of an array
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of an array
function calculate_mean(arr)
    return mean(arr)
end

# Function to calculate both sum and mean
function array_stats(arr)
    arr_sum = calculate_sum(arr)
    arr_mean = calculate_mean(arr)
    return arr_sum, arr_mean
end

# Example usage
println("Basic Array Operations in Julia")
println("="^30)

# Create a sample array
sample_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
println("Sample array: ", sample_array)

# Calculate sum
total = calculate_sum(sample_array)
println("Sum: ", total)

# Calculate mean
avg = calculate_mean(sample_array)
println("Mean: ", avg)

# Calculate both
sum_val, mean_val = array_stats(sample_array)
println("Sum (using array_stats): ", sum_val)
println("Mean (using array_stats): ", mean_val)

# Test with different arrays
println("\nTesting with different arrays:")
test_arrays = [
    [1, 2, 3],
    [10, 20, 30, 40],
    [2.5, 3.7, 1.2, 4.8, 5.1],
    [100]
]

for (i, arr) in enumerate(test_arrays)
    sum_val, mean_val = array_stats(arr)
    println("Array $i: $arr -> Sum: $sum_val, Mean: $mean_val")
end