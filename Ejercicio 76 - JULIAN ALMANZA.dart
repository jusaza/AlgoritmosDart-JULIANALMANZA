import 'dart:math' as math;

class PromediosEscolares {
  void calcularPromedios(int grupos, int alumnosPorGrupo, int materiasPorAlumno) {
    double promedioTotalGeneral = 0;
    int totalCalificaciones = 0;
    
    for (int g = 1; g <= grupos; g++) {
      double promedioGrupo = 0;
      
      for (int a = 1; a <= alumnosPorGrupo; a++) {
        double promedioAlumno = 0;
        
        for (int m = 1; m <= materiasPorAlumno; m++) {
          double calif1 = math.Random().nextDouble() * 20;
          double calif2 = math.Random().nextDouble() * 20;
          double calif3 = math.Random().nextDouble() * 20;
          double promedioMateria = (calif1 + calif2 + calif3) / 3;
          
          promedioAlumno += promedioMateria;
          promedioTotalGeneral += promedioMateria;
          totalCalificaciones++;
        }
        
        promedioAlumno /= materiasPorAlumno;
        promedioGrupo += promedioAlumno;
        
        print('Grupo $g, Alumno $a: ${promedioAlumno.toStringAsFixed(2)}');
      }
      
      promedioGrupo /= alumnosPorGrupo;
      print('Promedio Grupo $g: ${promedioGrupo.toStringAsFixed(2)}');
    }
    
    promedioTotalGeneral /= totalCalificaciones;
    print('Promedio General: ${promedioTotalGeneral.toStringAsFixed(2)}');
  }
}

