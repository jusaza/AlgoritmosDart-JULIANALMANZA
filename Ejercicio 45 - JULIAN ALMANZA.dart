Map<String, dynamic> resolverEcuacionCuadratica(double A, double B, double C) {
  double discriminante = B * B - 4 * A * C;
  
  if (discriminante == 0) {
    double x = -B / (2 * A);
    return {'tipo': 'raiz_unica', 'x1': x, 'x2': x};
  } else if (discriminante > 0) {
    double x1 = (-B + Math.sqrt(discriminante)) / (2 * A);
    double x2 = (-B - Math.sqrt(discriminante)) / (2 * A);
    return {'tipo': 'dos_raices_reales', 'x1': x1, 'x2': x2};
  } else {
    return {'tipo': 'raices_complejas'};
  }
}

