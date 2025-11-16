double calcularInteresDiario(double capital, double tasaInteres, int semanas) {
  double tasaDiaria = tasaInteres / 365;
  int dias = semanas * 7;
  
  for (int i = 0; i < dias; i++) {
    double interes = capital * tasaDiaria;
    capital += interes;
  }
  
  return capital;
}

