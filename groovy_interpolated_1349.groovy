// Ejemplos de cadenas interpoladas en Groovy

def nombre = "Groovy"
def version = 4
def lenguaje = "programación"

// Interpolación básica con $
println "Bienvenido a $nombre, el lenguaje de $lenguamiento"

// Interpolación con expresiones
println "La versión es ${version} y la siguiente será ${version + 1}"

// Interpolación con métodos
def texto = "hola mundo"
println "Texto en mayúsculas: ${texto.toUpperCase()}"

// Interpolación con listas
def frutas = ["manzana", "banana", "naranja"]
println "Las frutas son: ${frutas.join(', ')}"

// Interpolación multilínea
def mensaje = """
Este es un mensaje multilínea
que usa interpolación para mostrar:
- Nombre: $nombre
- Versión: ${version}
- Frutas: ${frutas.size()} elementos
"""
println mensaje

// Interpolación con formato de números
def precio = 19.99
println "El precio es \$${String.format('%.2f', precio)}"

println "\n¡Cadenas interpoladas guardadas exitosamente!"
