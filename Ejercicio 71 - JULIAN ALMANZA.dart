class NinoHuerfano {
  String sexo;
  int edad;
  String orfanatorio;
  String estado;
  
  NinoHuerfano(this.sexo, this.edad, this.orfanatorio, this.estado);
}

class EstadisticasUNICEF {
  List<NinoHuerfano> ninos = [];
  
  void agregarNino(NinoHuerfano nino) {
    ninos.add(nino);
  }
  
  void generarEstadisticas() {
    if (ninos.isEmpty) return;
    
    int totalNinos = ninos.length;
    int tachira = ninos.where((n) => n.estado == 'Táchira').length;
    int distritoCapital = ninos.where((n) => n.estado == 'Distrito Capital').length;
    
    double porcentajeTachira = (tachira / totalNinos) * 100;
    double porcentajeDistritoCapital = (distritoCapital / totalNinos) * 100;
    
    Map<String, int> gruposEdad = {
      'Grupo 1 (<1 año)': ninos.where((n) => n.edad < 1).length,
      'Grupo 2 (1-3 años)': ninos.where((n) => n.edad >= 1 && n.edad <= 3).length,
      'Grupo 3 (4-6 años)': ninos.where((n) => n.edad >= 4 && n.edad <= 6).length,
      'Grupo 4 (>6 años)': ninos.where((n) => n.edad > 6).length,
    };
    
    int ninosSexoM = ninos.where((n) => n.sexo == 'M').length;
    int ninosSexoF = ninos.where((n) => n.sexo == 'F').length;
    double porcentajeM = (ninosSexoM / totalNinos) * 100;
    double porcentajeF = (ninosSexoF / totalNinos) * 100;
    
    print('=== ESTADÍSTICAS UNICEF ===');
    print('Porcentaje Táchira: ${porcentajeTachira.toStringAsFixed(2)}%');
    print('Porcentaje Distrito Capital: ${porcentajeDistritoCapital.toStringAsFixed(2)}%');
    print('Grupos por edad: $gruposEdad');
    print('Niños: $ninosSexoM (${porcentajeM.toStringAsFixed(2)}%)');
    print('Niñas: $ninosSexoF (${porcentajeF.toStringAsFixed(2)}%)');
  }
}

