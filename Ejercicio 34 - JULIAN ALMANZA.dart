double aumentoPorCategoria(int categoria, double sueldo) {
  switch (categoria) {
    case 1:
      return sueldo * 1.15;
    case 2:
      return sueldo * 1.10;
    case 3:
      return sueldo * 1.08;
    case 4:
      return sueldo * 1.07;
    default:
      return sueldo;
  }
}

