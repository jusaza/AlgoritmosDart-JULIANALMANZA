class Persona {
  int edad;
  String nivelEducacion;
  String situacionActual;
  
  Persona(this.edad, this.nivelEducacion, this.situacionActual);
}

class Municipio {
  String codigo;
  List<Persona> personas;
  
  Municipio(this.codigo, this.personas);
}

class ProcesadorOCEI {
  List<Municipio> municipios = [];
  
  void procesarDatos() {
    print('=== PROCESAMIENTO OCEI ===');
    
    for (var municipio in municipios) {
      int count = municipio.personas.where((p) => 
          p.situacionActual == 'D' && 
          p.nivelEducacion == 'N' && 
          p.edad > 25).length;
      
      print('Municipio ${municipio.codigo}: $count personas');
      
      double porcentaje = (count / municipio.personas.length) * 100;
      if (porcentaje > 50) {
        print('>>> CIUDAD CRÍTICA: ${municipio.codigo} (${porcentaje.toStringAsFixed(2)}%)');
      }
    }
    
    print('Análisis por estados completado.');
  }
}

