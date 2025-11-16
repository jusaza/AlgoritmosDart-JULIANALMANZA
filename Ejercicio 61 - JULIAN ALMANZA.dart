int multiplicacionRusa(int multiplicando, int multiplicador) {
  int resultado = 0;
  
  while (multiplicador > 0) {
    if (multiplicador % 2 != 0) {
      resultado += multiplicando;
    }
    multiplicando *= 2;
    multiplicador ~/= 2;
  }
  
  return resultado;
}

