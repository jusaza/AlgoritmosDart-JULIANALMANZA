Map<String, int> divisionRestasSucesivas(int dividendo, int divisor) {
  int cociente = 0;
  int resto = dividendo;
  
  while (resto >= divisor) {
    resto -= divisor;
    cociente++;
  }
  
  return {'cociente': cociente, 'resto': resto};
}

