double calificacionFinal(double p1, double p2, double p3, double examenFinal, double trabajoFinal) {
  double promedioParciales = (p1 + p2 + p3) / 3;
  return (promedioParciales * 0.55) + (examenFinal * 0.30) + (trabajoFinal * 0.15);
}

