Map<String, dynamic> sumaSerieAproximada199() {
  double suma = 0;
  int terminos = 0;
  double termino = 1.0;
  double mejorSuma = 0;
  int mejoresTerminos = 0;
  
  while (suma < 1.99) {
    suma += termino;
    terminos++;
    
    if (suma <= 1.99 && suma > mejorSuma) {
      mejorSuma = suma;
      mejoresTerminos = terminos;
    }
    
    termino /= 2;
  }
  
  return {'terminos': mejoresTerminos, 'suma': mejorSuma};
}

