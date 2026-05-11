import strutils, random, os, times

# Inicializar el generador de números aleatorios
randomize()

# Función para formatear nombre completo
proc formatearNombre(nombre: string, apellido: string): string =
  # Capitalizar primera letra de nombre y apellido
  let nombreCap = capitalizeAscii(nombre.toLower())
  let apellidoCap = capitalizeAscii(apellido.toLower())
  
  # Formatear como "Apellido, Nombre"
  return apellidoCap & ", " & nombreCap

# Generar nombre de archivo aleatorio
proc generarNombreArchivo(): string =
  let chars = "abcdefghijklmnopqrstuvwxyz0123456789"
  var nombre = ""
  for i in 1..8:
    nombre.add(chars[rand(chars.len - 1)])
  return nombre & ".txt"

# Datos de ejemplo
let nombre = "juan"
let apellido = "perez"

# Formatear el nombre completo
let nombreCompleto = formatearNombre(nombre, apellido)

# Generar nombre de archivo aleatorio
let nombreArchivo = generarNombreArchivo()

# Escribir al archivo
var archivo = open(nombreArchivo, fmWrite)
archivo.write("Nombre formateado: " & nombreCompleto & "\n")
archivo.write("Fecha: " & $now() & "\n")
archivo.close()

echo "Nombre formateado: " & nombreCompleto
echo "Guardado en archivo: " & nombreArchivo
