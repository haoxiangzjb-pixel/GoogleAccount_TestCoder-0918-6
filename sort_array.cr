# Crear un array con elementos desordenados
array = [5, 2, 8, 1, 9, 3, 7, 4, 6]

puts "Array original: #{array}"

# Ordenar el array
sorted_array = array.sort

puts "Array ordenado: #{sorted_array}"

# Generar un nombre de archivo aleatorio
random_suffix = Random.new.hex(8)
filename = "array_#{random_suffix}.txt"

# Guardar el array ordenado en el archivo
File.write(filename, sorted_array.join("\n"))

puts "Array guardado en: #{filename}"
