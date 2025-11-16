Map<String, double> distribuirPresupuesto(double presupuestoTotal) {
  return {
    'ginecologia': presupuestoTotal * 0.40,
    'traumatologia': presupuestoTotal * 0.30,
    'pediatria': presupuestoTotal * 0.30
  };
}

