double totalDineroBanco(Map<String, int> billetes) {
  Map<String, int> denominaciones = {
    '50000': 50000, '20000': 20000, '10000': 10000,
    '5000': 5000, '2000': 2000, '1000': 1000,
    '500': 500, '100': 100
  };
  
  double total = 0;
  billetes.forEach((denominacion, cantidad) {
    total += denominaciones[denominacion]! * cantidad;
  });
  
  return total;
}

