// Ejemplo de cadenas interpoladas en Groovy

def nombre = "Groovy"
def version = "4.0"
def numero = 42
def precio = 19.99
def frutas = ["manzana", "banana", "naranja"]

// Interpolación básica con variables
def saludo = "Hola, bienvenido a ${nombre}!"
println saludo

// Interpolación con expresiones aritméticas
def calculo = "El resultado de 2 + 2 es ${2 + 2}"
println calculo

// Interpolación con métodos y propiedades
def mensaje = "La versión ${version.toUpperCase()} tiene ${numero} características"
println mensaje

// Interpolación con formato de números
def precioFormateado = "El precio es \$${String.format('%.2f', precio)}"
println precioFormateado

// Interpolación con listas
def listaFrutas = "Las frutas disponibles son: ${frutas.join(', ')}"
println listaFrutas

// Interpolación multilínea
def descripcion = """
    Este es un ejemplo de cadena interpolada
    en Groovy. La variable nombre contiene: ${nombre}
    Y podemos hacer cálculos: ${numero * 2}
"""
println descripcion

// Interpolación con closures
def hora = "La hora actual es: ${new Date().format('HH:mm:ss')}"
println hora

println "\n¡Cadenas interpoladas en Groovy son muy poderosas!"
