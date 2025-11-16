String evaluarExpresion(int P, int Q) {
  double resultado = Math.pow(P, 3).toDouble() + 
                    Math.pow(Q, 4).toDouble() - 
                    2 * Math.pow(P, 2).toDouble();
  
  if (resultado > 680) {
    return 'P=$P, Q=$Q satisfacen la expresión';
  } else {
    return 'P=$P, Q=$Q NO satisfacen la expresión';
  }
}

