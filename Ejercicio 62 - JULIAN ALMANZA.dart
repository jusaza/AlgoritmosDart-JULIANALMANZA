class Empresa {
  int actividad;
  int localizacion;
  int numTrabajadores;
  
  Empresa(this.actividad, this.localizacion, this.numTrabajadores);
}

class EstadisticasEmpresas {
  List<Empresa> empresas = [];
  
  void agregarEmpresa(Empresa empresa) {
    empresas.add(empresa);
  }
  
  void generarEstadisticas() {
    int totalEmpresas = empresas.length;
    
    int agricolas = empresas.where((e) => e.actividad == 1).length;
    double porcentajeAgricolas = (agricolas / totalEmpresas) * 100;
    
    int mineras = empresas.where((e) => e.actividad == 3).length;
    int minerasSur = empresas.where((e) => e.actividad == 3 && e.localizacion == 2).length;
    double porcentajeMinerasSur = mineras > 0 ? (minerasSur / mineras) * 100 : 0;
    
    Map<int, double> promedioPorActividad = {};
    for (int i = 1; i <= 5; i++) {
      var empresasActividad = empresas.where((e) => e.actividad == i);
      if (empresasActividad.isNotEmpty) {
        promedioPorActividad[i] = empresasActividad
            .map((e) => e.numTrabajadores)
            .reduce((a, b) => a + b) / empresasActividad.length;
      }
    }
    
    Map<int, int> industrialesPorLocalizacion = {};
    for (int i = 1; i <= 4; i++) {
      industrialesPorLocalizacion[i] = 
          empresas.where((e) => e.actividad == 2 && e.localizacion == i).length;
    }
    
    int localizacionMayor = industrialesPorLocalizacion.entries
        .reduce((a, b) => a.value > b.value ? a : b).key;
    
    print('=== ESTADÍSTICAS EMPRESAS ===');
    print('Porcentaje agrícolas: ${porcentajeAgricolas.toStringAsFixed(2)}%');
    print('Porcentaje mineras del sur: ${porcentajeMinerasSur.toStringAsFixed(2)}%');
    print('Promedio trabajadores por actividad: $promedioPorActividad');
    print('Localización con más industriales: $localizacionMayor');
  }
}

