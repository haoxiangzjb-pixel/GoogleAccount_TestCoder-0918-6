# Julia script for basic array operations

# Function to calculate sum of an array
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of an array
function calculate_mean(arr)
    if length(arr) == 0
        return 0
    else
        return sum(arr) / length(arr)
    end
end

# Function to calculate other basic statistics
function calculate_min(arr)
    return minimum(arr)
end

function calculate_max(arr)
    return maximum(arr)
end

# Example usage
println("Basic Array Operations in Julia")

# Create a sample array
sample_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
println("Sample array: ", sample_array)

# Calculate and display results
println("Sum: ", calculate_sum(sample_array))
println("Mean: ", calculate_mean(sample_array))
println("Min: ", calculate_min(sample_array))
println("Max: ", calculate_max(sample_array))

# Test with another array
test_array = [5.5, 10.2, 3.8, 9.1, 7.4]
println("\nTest array: ", test_array)
println("Sum: ", calculate_sum(test_array))
println("Mean: ", calculate_mean(test_array))
println("Min: ", calculate_min(test_array))
println("Max: ", calculate_max(test_array))