class Vendedor {
  String codigo;
  int unidadesVendidas;
  double montoVendido;
  
  Vendedor(this.codigo, this.unidadesVendidas, this.montoVendido);
}

class Ciudad {
  String codigo;
  String nombre;
  int unidadesEsperadas;
  List<Vendedor> vendedores = [];
  
  Ciudad(this.codigo, this.nombre, this.unidadesEsperadas);
  
  void agregarVendedor(Vendedor v) {
    vendedores.add(v);
  }
  
  int totalUnidades() {
    int total = 0;
    for (var v in vendedores) {
      total += v.unidadesVendidas;
    }
    return total;
  }
  
  double montoTotal() {
    double total = 0;
    for (var v in vendedores) {
      total += v.montoVendido;
    }
    return total;
  }
  
  Map<String, double> calcularComisiones() {
    double comisionTienda = 0;
    double comisionCalle = 0;
    
    for (var v in vendedores) {
      if (v.codigo.startsWith('11')) {
        comisionTienda += v.montoVendido * 0.10;
      } else if (v.codigo.startsWith('12')) {
        comisionCalle += v.montoVendido * 0.15;
      }
    }
    
    return {
      'tienda': comisionTienda,
      'calle': comisionCalle
    };
  }
  
  Vendedor? vendedorMenosUnidades() {
    if (vendedores.isEmpty) return null;
    
    Vendedor menor = vendedores[0];
    for (var v in vendedores) {
      if (v.unidadesVendidas < menor.unidadesVendidas) {
        menor = v;
      }
    }
    return menor;
  }
  
  bool alcanzoMeta() {
    return totalUnidades() >= unidadesEsperadas;
  }
}

class Estado {
  String codigo;
  String nombre;
  List<Ciudad> ciudades = [];
  
  Estado(this.codigo, this.nombre);
  
  void agregarCiudad(Ciudad c) {
    ciudades.add(c);
  }
  
  double montoNetoEstado() {
    double total = 0;
    for (var c in ciudades) {
      total += c.montoTotal();
    }
    return total;
  }
  
  double porcentajeNoAlcanzaron() {
    if (ciudades.isEmpty) return 0;
    
    int noAlcanzaron = 0;
    for (var c in ciudades) {
      if (!c.alcanzoMeta()) {
        noAlcanzaron++;
      }
    }
    return (noAlcanzaron / ciudades.length) * 100;
  }
  
  int ciudadesExito() {
    int count = 0;
    for (var c in ciudades) {
      double porcentaje = (c.totalUnidades() / c.unidadesEsperadas) * 100;
      if (porcentaje >= 140 && porcentaje <= 160) {
        count++;
      }
    }
    return count;
  }
}

void generarReportes(List<Estado> estados) {
  print('=== INFORME EMPRESA DE COMPUTACIÓN ===\n');
  
  print('1. REPORTE POR CIUDAD:');
  print('--------------------------------------------------');
  
  for (var estado in estados) {
    for (var ciudad in estado.ciudades) {
      var comisiones = ciudad.calcularComisiones();
      var vendedorMenor = ciudad.vendedorMenosUnidades();
      
      print('Ciudad: ${ciudad.nombre} (Código: ${ciudad.codigo})');
      print('  Unidades vendidas: ${ciudad.totalUnidades()}');
      print('  Monto total: Bs. ${ciudad.montoTotal().toStringAsFixed(2)}');
      print('  Comisión tienda: Bs. ${comisiones['tienda']!.toStringAsFixed(2)}');
      print('  Comisión calle: Bs. ${comisiones['calle']!.toStringAsFixed(2)}');
      
      if (vendedorMenor != null) {
        print('  Vendedor con menos unidades: ${vendedorMenor.codigo}');
      }
      
      print('  ¿Alcanzó meta? ${ciudad.alcanzoMeta() ? "SÍ" : "NO"}');
      print('');
    }
  }
  
  print('2. REPORTE POR ESTADO:');
  print('--------------------------------------------------');
  
  for (var estado in estados) {
    print('Estado: ${estado.nombre} (Código: ${estado.codigo})');
    print('  Monto neto vendido: Bs. ${estado.montoNetoEstado().toStringAsFixed(2)}');
    print('  % Ciudades que no alcanzaron meta: ${estado.porcentajeNoAlcanzaron().toStringAsFixed(2)}%');
    print('  Ciudades con 40-60% más ventas: ${estado.ciudadesExito()}');
    print('');
  }
}

