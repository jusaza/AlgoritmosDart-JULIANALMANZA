Map<String, double> planificacionFinanciera(double capitalActual) {
  double prestamo = 0;
  double nuevoSaldo = capitalActual;
  
  if (capitalActual < 0) {
    prestamo = 10000 - capitalActual;
    nuevoSaldo = 10000;
  } else if (capitalActual <= 20000) {
    prestamo = 20000 - capitalActual;
    nuevoSaldo = 20000;
  }
  
  double equipoComputo = 5000;
  double mobiliario = 2000;
  double resto = nuevoSaldo - equipoComputo - mobiliario;
  double insumos = resto / 2;
  double incentivos = resto / 2;
  
  return {
    'prestamo': prestamo,
    'equipo_computo': equipoComputo,
    'mobiliario': mobiliario,
    'insumos': insumos,
    'incentivos': incentivos
  };
}

