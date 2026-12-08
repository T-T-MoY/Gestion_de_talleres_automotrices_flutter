// PARTE DE: Limbert — TODO: datos de la orden y etapas del simulador.
// MODIFICADO POR: Cristhian — Se agregó 'servicioNombre' para calcular reportes.

/// Orden de trabajo del taller.
class OrdenTrabajo {
  OrdenTrabajo({
    required this.id,
    required this.placa,
    required this.etapa,
    required this.total,
    this.servicioNombre = 'Mantenimiento General', // <-- CAMPO NUEVO
    List<String>? repuestosUsados,
  }) : assert(etapa >= 1 && etapa <= 4, 'La etapa debe estar entre 1 y 4.'),
       repuestosUsados = repuestosUsados ?? [];

  String id;
  String placa;

  /// Etapa actual de la reparación (1 a 4).
  int etapa;
  double total;

  /// Nombre del servicio realizado (para los reportes)
  String servicioNombre; // <-- CAMPO NUEVO

  /// Nombres de los repuestos que se descontarán del inventario.
  List<String> repuestosUsados;

  /// Lista en memoria (RAM). Se llena desde el simulador de reparación.
  static final List<OrdenTrabajo> listaRAM = [];
}