# Create a multidimensional array in Julia and save it to a file with a random name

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

# If JLD2 is not available, install it first
try
    using Pkg
    Pkg.add("JLD2")
    using JLD2  # Using JLD2 package to save Julia objects
catch e
    println("Error installing JLD2: ", e)
    exit(1)
end

# Save both arrays to the file
jldopen(random_name, "w") do file
    write(file, "array_3d", array_3d)
    write(file, "matrix_2d", matrix_2d)
end

println("\nArrays saved to file: ", random_name)

# Verify by reading the file back
jldopen(random_name, "r") do file
    loaded_array_3d = read(file, "array_3d")
    loaded_matrix_2d = read(file, "matrix_2d")
    
    println("\nVerification - loaded 3D array:")
    println(loaded_array_3d)
    println("\nVerification - loaded 2D matrix:")
    println(loaded_matrix_2d)
end