String decisionCompra(double precio, double devaluacionAuto, double incrementoTerreno) {
  double devaluacionTresAños = devaluacionAuto * 3;
  double incrementoTresAños = incrementoTerreno * 3;
  
  if (devaluacionTresAños <= incrementoTresAños / 2) {
    return 'Comprar automóvil';
  } else {
    return 'Comprar terreno';
  }
}

