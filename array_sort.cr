# Creamos un array con elementos desordenados
array = [5, 2, 8, 1, 9, 3]

# Ordenamos el array
sorted_array = array.sort

# Generamos un nombre de archivo aleatorio
require "random"
filename = "sorted_array_#{Random.rand(1000000)}.txt"

# Guardamos el array ordenado en el archivo
File.write(filename, sorted_array.join(", "))

puts "Array ordenado guardado en: #{filename}"