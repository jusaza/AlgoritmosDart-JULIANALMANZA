String deportePorTemperatura(double temperatura) {
  if (temperatura > 85) {
    return 'Natación';
  } else if (temperatura > 70) {
    return 'Tenis';
  } else if (temperatura > 32) {
    return 'Golf';
  } else if (temperatura > 10) {
    return 'Esquí';
  } else {
    return 'Marcha';
  }
}

