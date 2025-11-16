Map<String, double> calculoInversion(double montoHipoteca, double inversionTotal) {
  double inversionPersona, inversionSocio;
  
  if (montoHipoteca < 1000000) {
    inversionPersona = inversionTotal * 0.50;
    inversionSocio = inversionTotal * 0.50;
  } else {
    inversionPersona = montoHipoteca;
    double resto = inversionTotal - montoHipoteca;
    inversionPersona += resto / 2;
    inversionSocio = resto / 2;
  }
  
  return {
    'inversion_persona': inversionPersona,
    'inversion_socio': inversionSocio
  };
}

