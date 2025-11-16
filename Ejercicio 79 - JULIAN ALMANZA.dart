class Libro {
  String codigo;
  String genero;
  int numPaginas;
  
  Libro(this.codigo, this.genero, this.numPaginas);
}

class Autor {
  String apellido;
  List<Libro> libros;
  
  Autor(this.apellido, this.libros);
  
  int get totalPaginas => libros.map((l) => l.numPaginas).reduce((a, b) => a + b);
  Libro get libroMayorPaginas => libros.reduce((a, b) => a.numPaginas > b.numPaginas ? a : b);
  int get cantidadLibros => libros.length;
}

class Libreria {
  List<Autor> autores = [];
  
  void generarEstadisticas() {
    if (autores.isEmpty) return;
    
    int totalLibros = autores.map((a) => a.cantidadLibros).reduce((a, b) => a + b);
    
    int librosCienciaFiccion = 0;
    int librosCienciaFiccionRomance = 0;
    
    for (var autor in autores) {
      for (var libro in autor.libros) {
        if (libro.genero == 'ciencia ficcion') {
          librosCienciaFiccion++;
        }
        if (libro.genero == 'ciencia ficcion' || libro.genero == 'romance') {
          librosCienciaFiccionRomance++;
        }
      }
    }
    
    double porcentajeCienciaFiccion = (librosCienciaFiccion / totalLibros) * 100;
    
    var autorTop = autores.reduce((a, b) => a.cantidadLibros > b.cantidadLibros ? a : b);
    
    print('=== ESTADÍSTICAS LIBRERÍA ===');
    print('Porcentaje ciencia ficción: ${porcentajeCienciaFiccion.toStringAsFixed(2)}%');
    print('Libros ciencia ficción y romance: $librosCienciaFiccionRomance');
    print('Autor con más libros: ${autorTop.apellido} (${autorTop.cantidadLibros} libros)');
    
    for (var autor in autores) {
      print('${autor.apellido}: ${autor.totalPaginas} páginas, Libro mayor: ${autor.libroMayorPaginas.codigo} (${autor.libroMayorPaginas.numPaginas} páginas)');
    }
  }
}

