# Crear una lista en Elixir
original_list = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, -1, -2, -3]

# Filtrar la lista para obtener solo los números positivos
filtered_list = Enum.filter(original_list, fn x -> x > 0 end)

# Mapear la lista filtrada para elevar al cuadrado cada número
mapped_list = Enum.map(filtered_list, fn x -> x * x end)

# Mostrar los resultados
IO.puts("Lista original: #{inspect(original_list)}")
IO.puts("Lista filtrada (solo positivos): #{inspect(filtered_list)}")
IO.puts("Lista mapeada (cuadrados): #{inspect(mapped_list)}")