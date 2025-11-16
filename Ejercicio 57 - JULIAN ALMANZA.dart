double raizCuadradaHeron(double numero) {
  if (numero <= 0) throw ArgumentError('El número debe ser positivo');
  
  double x = 0.1;
  double rn = (x + numero / x) / 2;
  
  while ((x - rn).abs() > 0.000001) {
    x = rn;
    rn = (x + numero / x) / 2;
  }
  
  return rn;
}

