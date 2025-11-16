Map<String, double> financiamientoCompra(double montoCompra) {
  double inversionPropia, prestamoBanco, creditoFabricante;
  
  if (montoCompra > 500000) {
    inversionPropia = montoCompra * 0.55;
    prestamoBanco = montoCompra * 0.30;
    creditoFabricante = montoCompra * 0.15;
  } else {
    inversionPropia = montoCompra * 0.70;
    prestamoBanco = 0;
    creditoFabricante = montoCompra * 0.30;
  }
  
  double intereses = creditoFabricante * 0.20;
  
  return {
    'inversion_propia': inversionPropia,
    'prestamo_banco': prestamoBanco,
    'credito_fabricante': creditoFabricante,
    'intereses': intereses
  };
}

