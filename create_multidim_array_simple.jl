# Create a multidimensional array in Julia and save it to a file with a random name using built-in serialization

# Create a 3D multidimensional array (4x3x2)
array_3d = Array{Float64, 3}(undef, 4, 3, 2)
for i in 1:4
    for j in 1:3
        for k in 1:2
            array_3d[i, j, k] = i * 100 + j * 10 + k
        end
    end
end

# Display the array
println("Created 3D array (4x3x2):")
println(array_3d)

# Create another multidimensional array - a 2D matrix
matrix_2d = [
    [1 2 3 4];
    [5 6 7 8];
    [9 10 11 12]
]

println("\nCreated 2D matrix (3x4):")
println(matrix_2d)

# Create a random filename
random_name = "multidim_array_" * string(floor(Int, rand() * 1000000)) * ".dat"

# Save the arrays to the file using the Serialization module
using Serialization

# Write the arrays to the file
open(random_name, "w") do file
    serialize(file, array_3d)
    serialize(file, matrix_2d)
end

println("\nArrays saved to file: ", random_name)

# Verify by reading the file back
loaded_arrays = []
open(random_name, "r") do file
    loaded_array_3d = deserialize(file)
    loaded_matrix_2d = deserialize(file)
    
    println("\nVerification - loaded 3D array:")
    println(loaded_array_3d)
    println("\nVerification - loaded 2D matrix:")
    println(loaded_matrix_2d)
    
    push!(loaded_arrays, loaded_array_3d, loaded_matrix_2d)
end

println("\nFile listing in current directory:")
run(`ls -la multidim_array_*.dat`)