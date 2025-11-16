class Pagare {
  String numero;
  DateTime fechaVencimiento;
  double monto;
  
  Pagare(this.numero, this.fechaVencimiento, this.monto);
}

class Cliente {
  String codigo;
  String nombre;
  String direccion;
  String codigoEstado;
  String codigoAgencia;
  List<Pagare> pagares;
  
  Cliente(this.codigo, this.nombre, this.direccion, this.codigoEstado, this.codigoAgencia, this.pagares);
}

