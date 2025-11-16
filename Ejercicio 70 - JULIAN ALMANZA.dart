class EstacionClimatica {
  List<Map<String, double>> temperaturas = [];
  
  void agregarTemperatura(double max, double min) {
    temperaturas.add({'max': max, 'min': min});
  }
  
  void generarEstadisticas() {
    if (temperaturas.isEmpty) return;
    
    int totalDias = temperaturas.length;
    double sumaMax = 0, sumaMin = 0;
    int errores = 0;
    
    for (var temp in temperaturas) {
      sumaMax += temp['max']!;
      sumaMin += temp['min']!;
      
      if (temp['max']! < 14 || temp['max']! > 30 || 
          temp['min']! < 14 || temp['min']! > 30) {
        errores++;
      }
    }
    
    double mediaMax = sumaMax / totalDias;
    double mediaMin = sumaMin / totalDias;
    double porcentajeErrores = (errores / totalDias) * 100;
    
    print('=== ESTADÍSTICAS CLIMÁTICAS ===');
    print('Total días: $totalDias');
    print('Media máxima: ${mediaMax.toStringAsFixed(2)}°C');
    print('Media mínima: ${mediaMin.toStringAsFixed(2)}°C');
    print('Errores: $errores');
    print('Porcentaje errores: ${porcentajeErrores.toStringAsFixed(2)}%');
  }
}

