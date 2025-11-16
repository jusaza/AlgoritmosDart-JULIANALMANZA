import 'dart:math' as math;

class PuntoVenta {
  String codigo;
  int producto1Vendido;
  int producto2Vendido;
  int producto3Vendido;
  
  PuntoVenta(this.codigo, this.producto1Vendido, this.producto2Vendido, this.producto3Vendido);
  
  int get totalUnidades => producto1Vendido + producto2Vendido + producto3Vendido;
  double get montoNeto => (producto1Vendido * 100) + (producto2Vendido * 150) + (producto3Vendido * 200);
  double get comisionVendedores => montoNeto * 0.10;
  
  int get productoMenorVendido {
    List<int> ventas = [producto1Vendido, producto2Vendido, producto3Vendido];
    return ventas.indexOf(ventas.reduce(math.min)) + 1;
  }
}

