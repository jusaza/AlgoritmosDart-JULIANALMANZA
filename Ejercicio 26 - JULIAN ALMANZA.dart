double calcularExpresion(int A, int B, int C, int D) {
  if (D == 0) {
    return Math.pow(A - C, 2).toDouble();
  } else if (D > 0) {
    return Math.pow(A - B, 2).toDouble() / D;
  }
  return 0;
}

