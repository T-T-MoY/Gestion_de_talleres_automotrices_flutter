// PARTE DE: Limbert — vehículos de muestra y lista RAM vinculada por CI.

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

  /// Lista inicial en memoria (RAM), vinculada con los clientes por CI.
  static final List<Vehiculo> listaRAM = [
    Vehiculo(
      placa: '4821-KLP',
      marca: 'Toyota',
      modelo: 'Corolla',
      anio: 2021,
      km: 34500,
      ciDueno: '8451290',
    ),
    Vehiculo(
      placa: '5190-TBN',
      marca: 'Suzuki',
      modelo: 'Vitara',
      anio: 2022,
      km: 28200,
      ciDueno: '9120441',
    ),
    Vehiculo(
      placa: '5934-LPZ',
      marca: 'Nissan',
      modelo: 'Versa',
      anio: 2025,
      km: 28500,
      ciDueno: '7045123',
    ),
  ];
}
