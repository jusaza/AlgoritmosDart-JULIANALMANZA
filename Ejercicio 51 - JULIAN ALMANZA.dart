Map<String, int> sucesionAritmetica() {
  List<int> sucesion = [6];
  int suma = 6;
  
  for (int i = 1; i < 12; i++) {
    int termino = 6 + (i * 5);
    sucesion.add(termino);
    suma += termino;
  }
  
  return {
    'termino_12': sucesion[11],
    'suma_12_terminos': suma
  };
}

