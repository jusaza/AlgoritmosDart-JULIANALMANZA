class EncuestaAlumno {
  int edad;
  String sexo;
  String estadoCivil;
  String especialidad;
  
  EncuestaAlumno(this.edad, this.sexo, this.estadoCivil, this.especialidad);
}

class ProcesadorEncuesta {
  List<EncuestaAlumno> alumnos = [];
  
  void agregarAlumno(EncuestaAlumno alumno) {
    alumnos.add(alumno);
  }
  
  void generarEstadisticas() {
    if (alumnos.isEmpty) return;
    
    var mujeres = alumnos.where((a) => a.sexo == 'F');
    double promedioEdadMujeres = mujeres.isNotEmpty ? 
        mujeres.map((a) => a.edad).reduce((a, b) => a + b) / mujeres.length : 0;
    
    var hombres = alumnos.where((a) => a.sexo == 'M');
    double promedioEdadHombres = hombres.isNotEmpty ?
        hombres.map((a) => a.edad).reduce((a, b) => a + b) / hombres.length : 0;
    
    int totalMujeres = mujeres.length;
    int totalHombres = hombres.length;
    
    Map<String, double> porcentajeEstadoCivil = {};
    var estados = ['S', 'C', 'D', 'V'];
    for (var estado in estados) {
      int count = alumnos.where((a) => a.estadoCivil == estado).length;
      porcentajeEstadoCivil[estado] = (count / alumnos.length) * 100;
    }
    
    Map<String, Map<String, dynamic>> datosEspecialidad = {};
    var especialidades = alumnos.map((a) => a.especialidad).toSet();
    for (var esp in especialidades) {
      int count = alumnos.where((a) => a.especialidad == esp).length;
      datosEspecialidad[esp] = {
        'cantidad': count,
        'porcentaje': (count / alumnos.length) * 100
      };
    }
    
    int mujeresAdultas = alumnos.where((a) => a.sexo == 'F' && a.edad > 21).length;
    double porcentajeMujeresAdultas = (mujeresAdultas / totalMujeres) * 100;
    
    int hombresJovenes = alumnos.where((a) => a.sexo == 'M' && a.edad >= 18 && a.edad <= 20).length;
    double porcentajeHombresJovenes = (hombresJovenes / totalHombres) * 100;
    
    int hombresSolteros = alumnos.where((a) => a.sexo == 'M' && a.estadoCivil == 'S').length;
    int mujeresSolteras = alumnos.where((a) => a.sexo == 'F' && a.estadoCivil == 'S').length;
    
    print('=== ESTADÍSTICAS ENCUESTA ===');
    print('Promedio edad mujeres: ${promedioEdadMujeres.toStringAsFixed(2)}');
    print('Promedio edad hombres: ${promedioEdadHombres.toStringAsFixed(2)}');
    print('Total mujeres: $totalMujeres, Total hombres: $totalHombres');
    print('Porcentaje estado civil: $porcentajeEstadoCivil');
    print('Datos por especialidad: $datosEspecialidad');
    print('Mujeres adultas: ${porcentajeMujeresAdultas.toStringAsFixed(2)}%');
    print('Hombres jóvenes: ${porcentajeHombresJovenes.toStringAsFixed(2)}%');
    print('Hombres solteros: $hombresSolteros, Mujeres solteras: $mujeresSolteras');
  }
}

