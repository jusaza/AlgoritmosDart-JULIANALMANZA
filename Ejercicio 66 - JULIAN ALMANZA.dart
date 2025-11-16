class Maleta {
  String codigo;
  double peso;
  
  Maleta(this.codigo, this.peso);
}

class Pasajero {
  String numeroVuelo;
  String codigoAbordo;
  String nombre;
  List<Maleta> maletas;
  
  Pasajero(this.numeroVuelo, this.codigoAbordo, this.nombre, this.maletas);
  
  double get pesoTotal => maletas.map((m) => m.peso).reduce((a, b) => a + b);
  
  double get montoPagar {
    double peso = pesoTotal;
    if (peso <= 3) return 0;
    else if (peso <= 6) return 600;
    else if (peso <= 9) return 1200;
    else if (peso <= 12) return 1500;
    else if (peso <= 15) return 2000;
    else return 2500;
  }
  
  Maleta get maletaMayorPeso => maletas.reduce((a, b) => a.peso > b.peso ? a : b);
}

class Aerolinea {
  List<Pasajero> pasajeros = [];
  
  void procesarVuelos() {
    var vuelos = pasajeros.map((p) => p.numeroVuelo).toSet();
    
    for (var vuelo in vuelos) {
      var pasajerosVuelo = pasajeros.where((p) => p.numeroVuelo == vuelo).toList();
      
      print('=== VUELO $vuelo ===');
      for (var pasajero in pasajerosVuelo) {
        print('${pasajero.codigoAbordo} - ${pasajero.nombre}: ${pasajero.pesoTotal}kg - Bs. ${pasajero.montoPagar}');
      }
      
      for (var pasajero in pasajerosVuelo) {
        var maletaMayor = pasajero.maletaMayorPeso;
        print('${pasajero.nombre} - Maleta mayor: ${maletaMayor.codigo} (${maletaMayor.peso}kg)');
      }
      
      var pasajeroMayorPeso = pasajerosVuelo.reduce((a, b) => a.pesoTotal > b.pesoTotal ? a : b);
      var pasajeroMenorPeso = pasajerosVuelo.reduce((a, b) => a.pesoTotal < b.pesoTotal ? a : b);
      
      print('Mayor peso: ${pasajeroMayorPeso.nombre} - ${pasajeroMayorPeso.pesoTotal}kg');
      print('Menor peso: ${pasajeroMenorPeso.nombre} - ${pasajeroMenorPeso.pesoTotal}kg');
      
      double montoTotalVuelo = pasajerosVuelo.map((p) => p.montoPagar).reduce((a, b) => a + b);
      print('Monto total vuelo: Bs. $montoTotalVuelo');
    }
    
    int totalPasajeros = pasajeros.length;
    int noPagaron = pasajeros.where((p) => p.montoPagar == 0).length;
    double porcentajeNoPagaron = (noPagaron / totalPasajeros) * 100;
    
    print('=== ESTADÍSTICAS GENERALES ===');
    print('Porcentaje que no pagaron: ${porcentajeNoPagaron.toStringAsFixed(2)}%');
  }
}

