double pagoLuzElectrica(int lecturaAnterior, int lecturaActual, double costoKwh) {
  int consumo = lecturaActual - lecturaAnterior;
  return consumo * costoKwh;
}

