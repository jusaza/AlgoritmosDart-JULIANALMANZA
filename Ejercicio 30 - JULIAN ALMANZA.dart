int redondearCentena(int A, int B, int C, int D) {
  int numero = A * 1000 + B * 100 + C * 10 + D;
  int ultimasDosCifras = numero % 100;
  
  if (ultimasDosCifras < 50) {
    return numero - ultimasDosCifras;
  } else {
    return numero + (100 - ultimasDosCifras);
  }
}

