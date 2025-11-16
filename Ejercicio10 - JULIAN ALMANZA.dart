Map<String, double> conversionDivisas(double chelines, double dramas, double pesetas) {
  double pesetasDeChelines = chelines * 9.56871;
  double francosDeDramas = (dramas * 0.88607) / 20.110;
  double dolaresDePesetas = pesetas / 122.499;
  double lirasDePesetas = (pesetas / 9.289) * 100;
  
  return {
    'pesetas_chelines': pesetasDeChelines,
    'francos_dramas': francosDeDramas,
    'dolares_pesetas': dolaresDePesetas,
    'liras_pesetas': lirasDePesetas
  };
}

