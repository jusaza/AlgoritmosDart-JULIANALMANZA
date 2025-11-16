Map<String, double> calcularPiezasLamina() {
  double areaLamina = 4 * 1.5;
  double areaPieza = 0.5;
  int piezasPorLamina = (areaLamina / areaPieza).floor();
  double desperdicio = areaLamina - (piezasPorLamina * areaPieza);
  
  return {
    'piezas_por_lamina': piezasPorLamina.toDouble(),
    'desperdicio': desperdicio
  };
}

