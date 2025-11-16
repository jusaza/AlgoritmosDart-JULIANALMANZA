class Trabajador {
  String nombre;
  String cedula;
  String tipo;
  int numHijos;
  double asistencia;
  
  Trabajador(this.nombre, this.cedula, this.tipo, this.numHijos, this.asistencia);
  
  Map<String, double> calcularSueldoNeto() {
    double sueldoBase;
    switch (tipo) {
      case 'obrero': sueldoBase = 100000; break;
      case 'administrativo': sueldoBase = 165500; break;
      case 'ejecutivo': sueldoBase = 250000; break;
      default: sueldoBase = 0;
    }
    
    double aporteHijos = (numHijos > 5 ? 5 : numHijos) * sueldoBase * 0.10;
    double aporteAsistencia = asistencia > 95 ? sueldoBase * 0.05 : 0;
    
    double cajaAhorro = sueldoBase * 0.10;
    double seguroSocial = sueldoBase * 0.02;
    
    double sueldoNeto = sueldoBase + aporteHijos + aporteAsistencia - cajaAhorro - seguroSocial;
    
    return {
      'sueldo_base': sueldoBase,
      'aporte_hijos': aporteHijos,
      'aporte_asistencia': aporteAsistencia,
      'caja_ahorro': cajaAhorro,
      'seguro_social': seguroSocial,
      'sueldo_neto': sueldoNeto
    };
  }
}

