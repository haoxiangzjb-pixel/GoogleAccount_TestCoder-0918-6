# Script de Elixir que crea una lista, realiza filtrado y mapeo,
# y guarda el resultado en un archivo con nombre aleatorio

# Crear una lista de números del 1 al 20
lista = Enum.to_list(1..20)

IO.puts("Lista original:")
IO.inspect(lista)

# Filtrar los números pares
pares = Enum.filter(lista, fn x -> rem(x, 2) == 0 end)

IO.puts("\nNúmeros pares (filtrado):")
IO.inspect(pares)

# Mapear: elevar al cuadrado cada número par
cuadrados = Enum.map(pares, fn x -> x * x end)

IO.puts("\nCuadrados de los números pares (mapeo):")
IO.inspect(cuadrados)

# Generar un nombre de archivo aleatorio
nombre_archivo = "resultado_#{:rand.uniform(999999)}.txt"

# Guardar el resultado en el archivo
contenido = "Lista original: #{inspect(lista)}\n" <>
            "Números pares: #{inspect(pares)}\n" <>
            "Cuadrados de pares: #{inspect(cuadrados)}\n"

File.write!(nombre_archivo, contenido)

IO.puts("\nResultado guardado en: #{nombre_archivo}")
