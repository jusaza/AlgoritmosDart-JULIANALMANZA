Map<String, double> promedioMaterias(double matExamen, List<double> matTareas,
                                    double fisExamen, List<double> fisTareas,
                                    double quimExamen, List<double> quimTareas) {
  double promMatTareas = matTareas.reduce((a, b) => a + b) / matTareas.length;
  double promFisTareas = fisTareas.reduce((a, b) => a + b) / fisTareas.length;
  double promQuimTareas = quimTareas.reduce((a, b) => a + b) / quimTareas.length;
  
  double matematica = (matExamen * 0.90) + (promMatTareas * 0.10);
  double fisica = (fisExamen * 0.80) + (promFisTareas * 0.20);
  double quimica = (quimExamen * 0.85) + (promQuimTareas * 0.15);
  
  double promedioGeneral = (matematica + fisica + quimica) / 3;
  
  return {
    'matematica': matematica,
    'fisica': fisica,
    'quimica': quimica,
    'promedio_general': promedioGeneral
  };
}

