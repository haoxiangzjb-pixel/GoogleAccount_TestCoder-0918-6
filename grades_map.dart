import 'dart:io';
import 'dart:math';

void main() async {
  // Crear un Map para almacenar calificaciones
  Map<String, double> calificaciones = {
    'Matemáticas': 85.5,
    'Español': 92.0,
    'Ciencias': 78.5,
    'Historia': 88.0,
    'Inglés': 90.5,
  };

  // Imprimir las calificaciones
  print('Calificaciones:');
  calificaciones.forEach((materia, calificacion) {
    print('$materia: $calificacion');
  });

  // Guardar las calificaciones en un archivo
  var random = Random();
  String nombreArchivo = 'calificaciones_${random.nextInt(10000)}.txt';
  
  var file = File(nombreArchivo);
  var sink = file.openWrite();
  
  sink.write('Calificaciones:\n');
  calificaciones.forEach((materia, calificacion) {
    sink.write('$materia: $calificacion\n');
  });
  
  await sink.close();
  
  print('Calificaciones guardadas en: $nombreArchivo');
}