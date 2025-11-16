Map<String, double> resolverEcuaciones(double a, double b, double c, double d, double e, double f) {
  double denominador = a * e - b * d;
  if (denominador == 0) {
    throw Exception('El sistema no tiene solución única');
  }
  
  double x = (c * e - b * f) / denominador;
  double y = (a * f - c * d) / denominador;
  
  return {'x': x, 'y': y};
}

