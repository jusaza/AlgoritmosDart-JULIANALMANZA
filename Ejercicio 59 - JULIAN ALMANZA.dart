import 'dart:math' as math;

class ProcesadorNotas {
  List<Map<String, dynamic>> alumnos = [];
  
  void agregarAlumno(String nombre, double matematica, double programacion, double ingles) {
    alumnos.add({
      'nombre': nombre,
      'matematica': matematica,
      'programacion': programacion,
      'ingles': ingles
    });
  }
  
  void generarEstadisticas() {
    if (alumnos.isEmpty) return;
    
    double menorProgramacion = alumnos
        .map((a) => a['programacion'] as double)
        .reduce(math.min);
    
    int totalAlumnos = alumnos.length;
    int presentaronIngles = alumnos.where((a) => a['ingles'] > 0).length;
    double porcentajeNoIngles = ((totalAlumnos - presentaronIngles) / totalAlumnos) * 100;
    
    int aprobaronTodas = alumnos.where((a) => 
        a['matematica'] >= 10 && a['programacion'] >= 10 && a['ingles'] >= 10).length;
    
    double promedioProgramacion = alumnos
        .map((a) => a['programacion'] as double)
        .reduce((a, b) => a + b) / totalAlumnos;
    
    int reprobaronMatematica = alumnos.where((a) => a['matematica'] < 10).length;
    double porcentajeReprobaronMat = (reprobaronMatematica / totalAlumnos) * 100;
    
    print('=== ESTADÍSTICAS ACADÉMICAS ===');
    print('Nota menor Programación: $menorProgramacion');
    print('No presentaron inglés: ${porcentajeNoIngles.toStringAsFixed(2)}%');
    print('Aprobaron todas: $aprobaronTodas');
    print('Promedio Programación: ${promedioProgramacion.toStringAsFixed(2)}');
    print('Reprobaron Matemática: ${porcentajeReprobaronMat.toStringAsFixed(2)}%');
  }
}

