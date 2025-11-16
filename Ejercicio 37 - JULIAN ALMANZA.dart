Map<String, dynamic> analizarTriangulo(double a, double b, double c) {
  List<double> lados = [a, b, c]..sort();
  bool esTriangulo = lados[0] + lados[1] > lados[2];
  
  if (!esTriangulo) {
    return {'es_triangulo': false};
  }
  
  String tipo;
  if (a == b && b == c) {
    tipo = 'Equilátero';
  } else if (a == b || a == c || b == c) {
    tipo = 'Isósceles';
  } else {
    tipo = 'Escaleno';
  }
  
  double s = (a + b + c) / 2;
  double area = Math.sqrt(s * (s - a) * (s - b) * (s - c));
  
  return {
    'es_triangulo': true,
    'tipo': tipo,
    'area': area
  };
}

