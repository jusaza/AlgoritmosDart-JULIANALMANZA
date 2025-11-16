import 'dart:math' as math;

class Satelite {
  String nombre;
  String pais;
  double masa;
  double altura;
  
  Satelite(this.nombre, this.pais, this.masa, this.altura);
  
  double calcularFuerzaAtraccion() {
    const double G = 6.67259e-11;
    const double M_tierra = 5.97e24;
    double r = 6371000 + altura;
    return (G * masa * M_tierra) / (r * r);
  }
}

class AnalizadorNASA {
  List<Satelite> satelites = [];
  
  void agregarSatelite(Satelite satelite) {
    satelites.add(satelite);
  }
  
  void generarAnalisis() {
    if (satelites.isEmpty) return;
    
    var fuerzas = satelites.map((s) => s.calcularFuerzaAtraccion()).toList();
    double mayorFuerza = fuerzas.reduce(math.max);
    double menorFuerza = fuerzas.reduce(math.min);
    
    double fuerzaPromedio = fuerzas.reduce((a, b) => a + b) / fuerzas.length;
    
    double mayorMasa = satelites.map((s) => s.masa).reduce(math.max);
    
    double masaPromedio = satelites.map((s) => s.masa).reduce((a, b) => a + b) / satelites.length;
    
    double mayorAltura = satelites.map((s) => s.altura).reduce(math.max);
    double menorAltura = satelites.map((s) => s.altura).reduce(math.min);
    
    print('=== ANÁLISIS NASA ===');
    print('Mayor fuerza: ${mayorFuerza.toStringAsExponential(2)} N');
    print('Menor fuerza: ${menorFuerza.toStringAsExponential(2)} N');
    print('Fuerza promedio: ${fuerzaPromedio.toStringAsExponential(2)} N');
    print('Mayor masa: ${mayorMasa.toStringAsFixed(2)} kg');
    print('Masa promedio: ${masaPromedio.toStringAsFixed(2)} kg');
    print('Mayor altura: ${mayorAltura.toStringAsFixed(2)} m');
    print('Menor altura: ${menorAltura.toStringAsFixed(2)} m');
  }
}

