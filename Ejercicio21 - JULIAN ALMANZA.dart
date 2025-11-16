double porcentajeGananciaNaranjas(int cantidadNaranjas, double precioDocena, double gananciaTotal) {
  double costoTotal = (cantidadNaranjas / 12) * precioDocena;
  return ((gananciaTotal - costoTotal) / costoTotal) * 100;
}

