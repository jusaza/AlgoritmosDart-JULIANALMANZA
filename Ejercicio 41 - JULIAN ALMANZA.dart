Map<String, int> calcularReforestacion(double hectareas) {
  double metrosCuadrados = hectareas * 10000;
  
  double porcentajePino, porcentajeOyamel, porcentajeCedro;
  
  if (metrosCuadrados > 1000000) {
    porcentajePino = 0.70;
    porcentajeOyamel = 0.20;
    porcentajeCedro = 0.10;
  } else {
    porcentajePino = 0.50;
    porcentajeOyamel = 0.30;
    porcentajeCedro = 0.20;
  }
  
  double areaPino = metrosCuadrados * porcentajePino;
  double areaOyamel = metrosCuadrados * porcentajeOyamel;
  double areaCedro = metrosCuadrados * porcentajeCedro;
  
  int pinos = (areaPino / 10 * 8).round();
  int oyameles = (areaOyamel / 15 * 15).round();
  int cedros = (areaCedro / 18 * 10).round();
  
  return {
    'pinos': pinos,
    'oyameles': oyameles,
    'cedros': cedros
  };
}

