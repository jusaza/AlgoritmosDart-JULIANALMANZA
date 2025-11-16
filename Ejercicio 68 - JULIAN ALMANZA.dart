List<int> encontrarNumerosPerfectos(int cantidad) {
  List<int> perfectos = [];
  int numero = 2;
  
  while (perfectos.length < cantidad) {
    if (esNumeroPerfecto(numero)) {
      perfectos.add(numero);
    }
    numero++;
  }
  
  return perfectos;
}

bool esNumeroPerfecto(int numero) {
  int sumaDivisores = 0;
  for (int i = 1; i <= numero ~/ 2; i++) {
    if (numero % i == 0) {
      sumaDivisores += i;
    }
  }
  return sumaDivisores == numero;
}

