// PARTE DE: Beymar — TODO: 3 citas de ejemplo en RAM.

/// Cita agendada en el taller.
class Cita {
  Cita({
    required this.cliente,
    required this.placa,
    required this.servicio,
    required this.hora,
  });

  String cliente;
  String placa;
  String servicio;
  String hora;

  /// Lista en memoria (RAM). Se llena desde la agenda de citas.
  static final List<Cita> listaRAM = [];
}
