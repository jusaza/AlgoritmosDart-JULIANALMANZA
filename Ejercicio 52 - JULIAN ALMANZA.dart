Map<String, double> promedioPesoPorCategoria(List<Map<String, dynamic>> personas) {
  Map<String, List<double>> pesosPorCategoria = {
    'niños': [],
    'jovenes': [],
    'adultos': [],
    'viejos': []
  };
  
  for (var persona in personas) {
    int edad = persona['edad'];
    double peso = persona['peso'];
    
    if (edad <= 12) {
      pesosPorCategoria['niños']!.add(peso);
    } else if (edad <= 29) {
      pesosPorCategoria['jovenes']!.add(peso);
    } else if (edad <= 59) {
      pesosPorCategoria['adultos']!.add(peso);
    } else {
      pesosPorCategoria['viejos']!.add(peso);
    }
  }
  
  double calcularPromedio(List<double> lista) {
    if (lista.isEmpty) return 0;
    return lista.reduce((a, b) => a + b) / lista.length;
  }
  
  return {
    'niños': calcularPromedio(pesosPorCategoria['niños']!),
    'jovenes': calcularPromedio(pesosPorCategoria['jovenes']!),
    'adultos': calcularPromedio(pesosPorCategoria['adultos']!),
    'viejos': calcularPromedio(pesosPorCategoria['viejos']!)
  };
}

