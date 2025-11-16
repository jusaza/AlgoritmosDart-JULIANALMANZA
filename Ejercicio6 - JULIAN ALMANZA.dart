Map<String, double> porcentajeGenero(int hombres, int mujeres) {
  int total = hombres + mujeres;
  return {
    'hombres': (hombres / total) * 100,
    'mujeres': (mujeres / total) * 100
  };
}

