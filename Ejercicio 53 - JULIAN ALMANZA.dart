class NominaEmpleado {
  String nombre;
  String nacionalidad;
  int edad;
  int tipoEmpleado;
  double horasTrabajadas;
  
  NominaEmpleado(this.nombre, this.nacionalidad, this.edad, this.tipoEmpleado, this.horasTrabajadas);
  
  double get pagoPorHora {
    switch (tipoEmpleado) {
      case 1: return 5000;
      case 2: return 10000;
      case 3: return 15000;
      default: return 0;
    }
  }
  
  double get sueldoBruto => horasTrabajadas * pagoPorHora;
  
  double get seguroSocial => sueldoBruto > 100000 ? sueldoBruto * 0.03 : 0;
}

class ProcesadorNomina {
  List<NominaEmpleado> empleados = [];
  
  void agregarEmpleado(NominaEmpleado empleado) {
    empleados.add(empleado);
  }
  
  void calcularNomina() {
    double totalSueldos = 0;
    double promedioEdad = 0;
    Map<int, int> venezolanosPorTipo = {1: 0, 2: 0, 3: 0};
    int extranjerosEdadImpar = 0;
    
    for (var empleado in empleados) {
      totalSueldos += empleado.sueldoBruto;
      promedioEdad += empleado.edad;
      
      if (empleado.nacionalidad == 'V') {
        venezolanosPorTipo[empleado.tipoEmpleado] = 
            (venezolanosPorTipo[empleado.tipoEmpleado] ?? 0) + 1;
      }
      
      if (empleado.nacionalidad == 'E' && empleado.edad % 2 != 0) {
        extranjerosEdadImpar++;
      }
    }
    
    promedioEdad /= empleados.length;
    
    print('=== NÓMINA SEMANAL ===');
    print('Total sueldos: $totalSueldos');
    print('Promedio edad: ${promedioEdad.toStringAsFixed(2)}');
    print('Venezolanos por tipo: $venezolanosPorTipo');
    print('Extranjeros edad impar: $extranjerosEdadImpar');
  }
}

