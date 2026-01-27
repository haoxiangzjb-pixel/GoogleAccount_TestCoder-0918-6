# Función para calcular la desviación estándar y guardarla en un archivo con nombre aleatorio
calcular_sd_aleatorio <- function(datos) {
  # Validar que los datos sean numéricos
  if (!is.numeric(datos)) {
    stop("Los datos deben ser numéricos")
  }
  
  # Calcular la desviación estándar
  sd_resultado <- sd(datos)
  
  # Generar nombre de archivo con timestamp y número aleatorio
  timestamp <- format(Sys.time(), "%Y%m%d_%H%M%S")
  random_num <- sample(1:9999, 1)
  filename <- paste0("sd_result_", timestamp, "_", random_num, ".txt")
  
  # Guardar el resultado en el archivo
  writeLines(paste("Desviación Estándar:", sd_resultado), filename)
  
  # Retornar el resultado y el nombre del archivo
  return(list(
    desviacion_estandar = sd_resultado,
    archivo_guardado = filename
  ))
}

# Ejemplo de uso:
# datos <- c(2, 4, 6, 8, 10)
# resultado <- calcular_sd_aleatorio(datos)
# print(resultado)