bool tieneAnemia(int edadMeses, String sexo, double nivelHemoglobina) {
  if (edadMeses <= 1) {
    return nivelHemoglobina < 13;
  } else if (edadMeses <= 6) {
    return nivelHemoglobina < 10;
  } else if (edadMeses <= 12) {
    return nivelHemoglobina < 11;
  } else if (edadMeses <= 60) {
    return nivelHemoglobina < 11.5;
  } else if (edadMeses <= 120) {
    return nivelHemoglobina < 12.6;
  } else if (edadMeses <= 180) {
    return nivelHemoglobina < 13;
  } else {
    if (sexo.toLowerCase() == 'mujer') {
      return nivelHemoglobina < 12;
    } else {
      return nivelHemoglobina < 14;
    }
  }
}

