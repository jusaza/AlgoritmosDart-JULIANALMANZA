Map<String, double> calcularNomina(String nombre, double horasNormales, double pagoHoraNormal, 
                                  double horasExtras, int numHijos) {
  double sueldoBase = horasNormales * pagoHoraNormal;
  double pagoHoraExtra = pagoHoraNormal * 1.25;
  double sueldoExtras = horasExtras * pagoHoraExtra;
  double sueldoBruto = sueldoBase + sueldoExtras;
  
  double paroForzoso = sueldoBruto * 0.05;
  double politicaHabitacional = sueldoBruto * 0.02;
  double cajaAhorro = sueldoBruto * 0.07;
  double totalDeducciones = paroForzoso + politicaHabitacional + cajaAhorro;
  
  double actualizacionAcademica = 25000;
  double asignacionHijos = numHijos * 17300;
  double primaHogar = 18000;
  double totalAsignaciones = actualizacionAcademica + asignacionHijos + primaHogar;
  
  double sueldoNeto = sueldoBruto - totalDeducciones + totalAsignaciones;
  
  return {
    'sueldo_base': sueldoBase,
    'sueldo_extras': sueldoExtras,
    'sueldo_bruto': sueldoBruto,
    'deducciones': totalDeducciones,
    'asignaciones': totalAsignaciones,
    'sueldo_neto': sueldoNeto
  };
}

