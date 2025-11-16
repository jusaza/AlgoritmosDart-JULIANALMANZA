void tablaConversionTemperatura(double inicio, double fin, double intervalo) {
  print('Fahrenheit\tCelsius\t\tKelvin\t\tRankine');
  print('----------------------------------------------');
  
  for (double f = inicio; f <= fin; f += intervalo) {
    double c = 5 * (f - 32) / 9;
    double k = c + 273.15;
    double r = f + 459.67;
    
    print('${f.toStringAsFixed(1)}\t\t${c.toStringAsFixed(1)}\t\t${k.toStringAsFixed(1)}\t\t${r.toStringAsFixed(1)}');
  }
}

