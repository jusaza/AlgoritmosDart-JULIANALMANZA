class Factura {
  String numero;
  String nombreCliente;
  double monto;
  DateTime fechaCompra;
  DateTime fechaPago;
  
  Factura(this.numero, this.nombreCliente, this.monto, this.fechaCompra, this.fechaPago);
  
  int get diasTranscurridos => fechaPago.difference(fechaCompra).inDays;
  
  Map<String, double> calcularPago() {
    double interesMora = 0;
    double descuento = 0;
    double montoCancelar = monto;
    
    if (diasTranscurridos > 60) {
      interesMora = monto * 0.08;
    } else if (diasTranscurridos >= 31 && diasTranscurridos <= 59) {
      interesMora = monto * 0.06;
    } else if (diasTranscurridos <= 15) {
      descuento = monto * 0.02;
    }
    
    montoCancelar = monto + interesMora - descuento;
    
    return {
      'monto_cancelar': montoCancelar,
      'interes_mora': interesMora,
      'descuento': descuento
    };
  }
}

