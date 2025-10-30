#!/usr/bin/env groovy

// Ejemplo de cadenas interpoladas en Groovy
def nombre = "Juan"
def apellido = "Pérez"
def edad = 30
def ciudad = "Madrid"

// Interpolación de cadenas en Groovy
def mensaje1 = "Hola, me llamo ${nombre} ${apellido} y tengo ${edad} años."
def mensaje2 = "Vivo en la ciudad de ${ciudad}."
def mensaje3 = "${nombre} ${apellido} tiene una edad de ${edad} años y reside en ${ciudad}."

println mensaje1
println mensaje2
println mensaje3

// Ejemplo con expresiones
def precio = 15.50
def impuesto = 2.25
def total = "El precio total con impuestos es de ${precio + impuesto} euros."

println total

// Ejemplo con llamadas a métodos
def texto = "groovy"
def ejemploMetodo = "En ${texto.toUpperCase()} puedes usar interpolación de cadenas."

println ejemploMetodo