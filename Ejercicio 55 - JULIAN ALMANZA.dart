Map<String, dynamic> sumatoriaAproximada1000() {
  double suma = 0;
  int k = 1;
  
  while (suma <= 1000) {
    double termino = (k * k + 1) / k;
    if (suma + termino > 1000) break;
    suma += termino;
    k++;
  }
  
  return {'terminos': k - 1, 'suma': suma};
}

