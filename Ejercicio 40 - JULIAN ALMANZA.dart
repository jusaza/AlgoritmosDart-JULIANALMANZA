double pagoLuzConEscala(int lecturaAnterior, int lecturaActual) {
  int consumo = lecturaActual - lecturaAnterior;
  double costo = 0;
  
  if (consumo <= 100) {
    costo = 2622.00;
  } else if (consumo <= 300) {
    costo = 2622.00 + (consumo - 100) * 79.78;
  } else if (consumo <= 500) {
    costo = 2622.00 + (200 * 79.78) + (consumo - 300) * 89.52;
  } else {
    costo = 2622.00 + (200 * 79.78) + (200 * 89.52) + (consumo - 500) * 97.95;
  }
  
  return costo;
}

