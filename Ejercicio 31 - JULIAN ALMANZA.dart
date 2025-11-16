double calcularAlquiler(double distancia) {
  if (distancia <= 300) {
    return 5000;
  } else if (distancia <= 1000) {
    return 5000 + (distancia - 300) * 200;
  } else {
    return 5000 + (700 * 200) + (distancia - 1000) * 150;
  }
}

