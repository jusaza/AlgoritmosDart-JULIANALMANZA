import 'dart:math' as math;

class ProcesadorCuestionarios {
  List<List<int>> cuestionarios = [];
  
  void agregarCuestionario(List<int> respuestas) {
    cuestionarios.add(respuestas);
  }
  
  void procesarResultados() {
    List<double> promedios = [];
    double sumaTotal = 0;
    
    for (int i = 0; i < cuestionarios.length; i++) {
      double promedio = cuestionarios[i].reduce((a, b) => a + b) / cuestionarios[i].length;
      promedios.add(promedio);
      sumaTotal += promedio;
    }
    
    double promedioGeneral = sumaTotal / cuestionarios.length;
    double maxPromedio = promedios.reduce(math.max);
    double minPromedio = promedios.reduce(math.min);
    int indiceMax = promedios.indexOf(maxPromedio);
    int indiceMin = promedios.indexOf(minPromedio);
    
    int inferiores3 = promedios.where((p) => p < 3).length;
    int superiores4 = promedios.where((p) => p > 4).length;
    int entre45y5 = promedios.where((p) => p >= 4.5 && p <= 5).length;
    
    double porcentajeInferior3 = (inferiores3 / cuestionarios.length) * 100;
    double porcentaje45y5 = (entre45y5 / cuestionarios.length) * 100;
    
    print('=== RESULTADOS CUESTIONARIOS ===');
    print('Promedio general: ${promedioGeneral.toStringAsFixed(2)}');
    print('Máximo promedio: $maxPromedio (Cuestionario ${indiceMax + 1})');
    print('Mínimo promedio: $minPromedio (Cuestionario ${indiceMin + 1})');
    print('Porcentaje < 3 respecto > 4: ${porcentajeInferior3.toStringAsFixed(2)}%');
    print('Porcentaje entre 4.5 y 5: ${porcentaje45y5.toStringAsFixed(2)}%');
  }
}

