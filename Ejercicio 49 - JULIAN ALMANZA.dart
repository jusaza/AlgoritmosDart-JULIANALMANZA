class EstadisticasPrueba {
  int tresCorrectas = 0;
  int primeraSegunda = 0;
  int primeraTercera = 0;
  int segundaTercera = 0;
  int primeraAlMenos = 0;
  int segundaAlMenos = 0;
  int terceraAlMenos = 0;
  int ningunaCorrecta = 0;
  
  void procesarRespuestas(List<List<bool>> respuestas) {
    for (var persona in respuestas) {
      bool p1 = persona[0];
      bool p2 = persona[1];
      bool p3 = persona[2];
      
      if (p1 && p2 && p3) tresCorrectas++;
      if (p1 && p2 && !p3) primeraSegunda++;
      if (p1 && !p2 && p3) primeraTercera++;
      if (!p1 && p2 && p3) segundaTercera++;
      if (p1) primeraAlMenos++;
      if (p2) segundaAlMenos++;
      if (p3) terceraAlMenos++;
      if (!p1 && !p2 && !p3) ningunaCorrecta++;
    }
  }
  
  void mostrarResultados() {
    print('Estadísticas de la prueba:');
    print('Tres correctas: $tresCorrectas');
    print('Solo 1ra y 2da: $primeraSegunda');
    print('Solo 1ra y 3ra: $primeraTercera');
    print('Solo 2da y 3ra: $segundaTercera');
    print('1ra al menos: $primeraAlMenos');
    print('2da al menos: $segundaAlMenos');
    print('3ra al menos: $terceraAlMenos');
    print('Ninguna correcta: $ningunaCorrecta');
  }
}

