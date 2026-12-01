// PARTE DE: Cristhian — TODO: migrar los 6 servicios de ScreenServicios (tarifas, minutos y tips).

/// Servicio ofrecido por el taller (catálogo / tarifario).
class Servicio {
  Servicio({
    required this.nombre,
    required this.categoria,
    required this.tarifa,
    required this.minutos,
    required this.descripcion,
    required this.consejo,
  });

  String nombre;
  String categoria;
  double tarifa;
  int minutos;
  String descripcion;
  String consejo;

  /// Lista en memoria (RAM). Se llena desde la pantalla de catálogo.
  static final List<Servicio> listaRAM = [];
}
