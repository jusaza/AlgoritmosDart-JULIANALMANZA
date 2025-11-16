double porcentajeRecargo(double precioContado, double cuotaMensual) {
  double totalCuotas = cuotaMensual * 12;
  return ((totalCuotas - precioContado) / precioContado) * 100;
}

