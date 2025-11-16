Map<String, int> desgloseBilletes(int cantidad) {
  List<int> denominaciones = [50000, 20000, 10000, 5000, 2000, 1000, 500, 100, 50, 20, 10];
  Map<String, int> resultado = {};
  
  int resto = cantidad;
  
  for (int denominacion in denominaciones) {
    int cantidadBilletes = resto ~/ denominacion;
    if (cantidadBilletes > 0) {
      resultado[denominacion.toString()] = cantidadBilletes;
      resto %= denominacion;
    }
  }
  
  return resultado;
}

