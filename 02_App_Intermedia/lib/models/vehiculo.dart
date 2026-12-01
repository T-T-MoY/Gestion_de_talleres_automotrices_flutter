// PARTE DE: Limbert — TODO: lista inicial en RAM vinculada por CI.

/// Vehículo vinculado a un cliente mediante su carnet de identidad.
class Vehiculo {
  Vehiculo({
    required this.placa,
    required this.marca,
    required this.modelo,
    required this.anio,
    required this.km,
    required this.ciDueno,
  });

  String placa;
  String marca;
  String modelo;
  int anio;
  int km;

  /// CI del dueño (clave de vínculo con [Cliente]).
  String ciDueno;

  /// Lista en memoria (RAM). Se llena desde el formulario de vehículo.
  static final List<Vehiculo> listaRAM = [];
}
