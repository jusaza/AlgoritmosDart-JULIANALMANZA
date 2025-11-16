class Estado {
  String nombre;
  int poblacion;
  
  Estado(this.nombre, this.poblacion);
}

class AnalizadorPoblacion {
  List<Estado> estados = [];
  
  void agregarEstado(Estado estado) {
    estados.add(estado);
  }
  
  void generarAnalisis(int poblacionTotalPais) {
    if (estados.isEmpty) return;
    
    var estadoMayor = estados.reduce((a, b) => a.poblacion > b.poblacion ? a : b);
    
    var estadoMenor = estados.reduce((a, b) => a.poblacion < b.poblacion ? a : b);
    
    int total5Estados = estados.map((e) => e.poblacion).reduce((a, b) => a + b);
    double porcentajeTotal = (total5Estados / poblacionTotalPais) * 100;
    
    double promedioHabitantes = total5Estados / estados.length;
    
    print('=== ANÁLISIS POBLACIÓN ===');
    print('Estado mayor población: ${estadoMayor.nombre} (${estadoMayor.poblacion})');
    print('Estado menor población: ${estadoMenor.nombre} (${estadoMenor.poblacion})');
    print('Porcentaje respecto al país: ${porcentajeTotal.toStringAsFixed(2)}%');
    print('Promedio por estado: ${promedioHabitantes.toStringAsFixed(2)} habitantes');
  }
}

