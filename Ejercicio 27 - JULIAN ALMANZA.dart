String identificarFigura(double valor1, double valor2, double areaComparar) {
  double areaTriangulo = (valor1 * valor2) / 2;
  if ((areaTriangulo - areaComparar).abs() < 0.001) {
    return 'Triángulo';
  }
  
  double areaCirculo = Math.pi * Math.pow(valor1, 2);
  if ((areaCirculo - areaComparar).abs() < 0.001) {
    return 'Círculo';
  }
  
  double areaRectangulo = valor1 * valor2;
  if ((areaRectangulo - areaComparar).abs() < 0.001) {
    return 'Rectángulo';
  }
  
  return 'No coincide con ninguna figura conocida';
}

