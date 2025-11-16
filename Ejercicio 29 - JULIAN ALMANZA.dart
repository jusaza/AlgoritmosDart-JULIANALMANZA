Map<String, double> incentivosVentas(double ventasDepto1, double ventasDepto2, double ventasDepto3, double salarioBase) {
  double ventasTotales = ventasDepto1 + ventasDepto2 + ventasDepto3;
  double umbral = ventasTotales * 0.33;
  
  double extraDepto1 = ventasDepto1 > umbral ? salarioBase * 0.20 : 0;
  double extraDepto2 = ventasDepto2 > umbral ? salarioBase * 0.20 : 0;
  double extraDepto3 = ventasDepto3 > umbral ? salarioBase * 0.20 : 0;
  
  return {
    'depto1': salarioBase + extraDepto1,
    'depto2': salarioBase + extraDepto2,
    'depto3': salarioBase + extraDepto3
  };
}

