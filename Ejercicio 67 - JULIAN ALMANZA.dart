class CalculadoraPagos {
  double deuda = 12775;
  double primerPago = 100;
  double diferencia = 125;
  
  void calcularPagos() {
    double deudaRestante = deuda;
    int numeroPago = 1;
    double pagoActual = primerPago;
    double totalPagado = 0;
    
    print('N° Pago\tMonto Pago\tDeuda Pendiente');
    print('--------------------------------------');
    
    while (deudaRestante > 0) {
      double pago = pagoActual;
      if (pago > deudaRestante) {
        pago = deudaRestante;
      }
      
      deudaRestante -= pago;
      totalPagado += pago;
      
      print('$numeroPago\tBs. $pago\t\tBs. ${deudaRestante.toStringAsFixed(2)}');
      
      if (deudaRestante > 0) {
        pagoActual += diferencia;
        numeroPago++;
      }
    }
    
    print('\nTotal pagos: $numeroPago');
    print('Último pago: Bs. ${pagoActual - diferencia}');
    print('Total pagado: Bs. $totalPagado');
  }
}

