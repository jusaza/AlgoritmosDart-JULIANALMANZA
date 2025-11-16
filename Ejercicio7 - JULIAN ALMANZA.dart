Map<String, double> conversionMetros(double metros) {
  double pulgadas = metros * 39.27;
  double pies = pulgadas / 12;
  return {'pies': pies, 'pulgadas': pulgadas};
}

