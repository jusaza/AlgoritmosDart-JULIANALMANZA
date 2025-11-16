Map<String, double> calcularDescuento(String nombreCliente, double montoCompra) {
  double descuento = 0;
  
  if (montoCompra >= 500 && montoCompra <= 1000) {
    descuento = montoCompra * 0.05;
  } else if (montoCompra > 1000 && montoCompra <= 7000) {
    descuento = montoCompra * 0.11;
  } else if (montoCompra > 7000 && montoCompra <= 15000) {
    descuento = montoCompra * 0.18;
  } else if (montoCompra > 15000) {
    descuento = montoCompra * 0.25;
  }
  
  double montoPagar = montoCompra - descuento;
  
  return {
    'nombre_cliente': nombreCliente,
    'monto_compra': montoCompra,
    'descuento': descuento,
    'monto_pagar': montoPagar
  };
}

