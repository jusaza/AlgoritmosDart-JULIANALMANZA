Map<String, double> sueldoVendedor(double sueldoBase, double venta1, double venta2, double venta3) {
  double comisiones = (venta1 + venta2 + venta3) * 0.10;
  double total = sueldoBase + comisiones;
  return {'comisiones': comisiones, 'total': total};
}

