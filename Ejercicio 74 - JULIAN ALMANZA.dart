class Obrero {
  String nombre;
  List<int> produccionDiaria;
  
  Obrero(this.nombre, this.produccionDiaria);
  
  int get produccionSemanal => produccionDiaria.reduce((a, b) => a + b);
}

class Bloquera {
  List<Obrero> obreros = [];
  int unidadesEstablecidas = 1000;
  
  void agregarObrero(Obrero obrero) {
    obreros.add(obrero);
  }
  
  void generarReporte() {
    print('=== REPORTE BLOQUERA ===');
    
    for (var obrero in obreros) {
      int produccion = obrero.produccionSemanal;
      double porcentaje = (produccion / unidadesEstablecidas) * 100;
      print('${obrero.nombre}: $produccion unidades (${porcentaje.toStringAsFixed(2)}%)');
    }
    
    int totalProduccion = obreros.map((o) => o.produccionSemanal).reduce((a, b) => a + b);
    int alcanzaronMeta = obreros.where((o) => o.produccionSemanal >= unidadesEstablecidas).length;
    double porcentajeAlcanzaron = (alcanzaronMeta / obreros.length) * 100;
    
    var obreroTop = obreros.reduce((a, b) => a.produccionSemanal > b.produccionSemanal ? a : b);
    double promedioProduccion = totalProduccion / obreros.length;
    
    print('\nESTADÍSTICAS GENERALES:');
    print('Porcentaje que alcanzaron meta: ${porcentajeAlcanzaron.toStringAsFixed(2)}%');
    print('Mejor obrero: ${obreroTop.nombre} (${obreroTop.produccionSemanal} unidades)');
    print('Promedio producción: ${promedioProduccion.toStringAsFixed(2)} unidades');
  }
}

