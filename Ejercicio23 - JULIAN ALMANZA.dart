double ingresoToneladaMaiz(double M, double N, double B1, double B2, double B3, double B4) {
  double bultosHarina = (M / 24).floorToDouble();
  double harinaSuelta = M % 24;
  double ingresoHarina = (bultosHarina * B1) + (harinaSuelta * B3);
  
  double cajasAceite = (N / 15).floorToDouble();
  double aceiteSuelto = N % 15;
  double ingresoAceite = (cajasAceite * B2) + (aceiteSuelto * B4);
  
  return ingresoHarina + ingresoAceite;
}

