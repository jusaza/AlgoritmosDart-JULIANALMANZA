class MiembroClub {
  String nombre;
  double pesoAnterior;
  List<double> pesosBasculas;
  
  MiembroClub(this.nombre, this.pesoAnterior, this.pesosBasculas);
  
  Map<String, dynamic> calcularCambioPeso() {
    double promedioActual = pesosBasculas.reduce((a, b) => a + b) / pesosBasculas.length;
    double diferencia = promedioActual - pesoAnterior;
    String estado = diferencia > 0 ? 'SUBIO' : 'BAJO';
    
    return {
      'estado': estado,
      'kilos': diferencia.abs(),
      'promedio_actual': promedioActual
    };
  }
}

