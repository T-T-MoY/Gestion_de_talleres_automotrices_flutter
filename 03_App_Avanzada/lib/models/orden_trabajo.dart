// PARTE DE: Limbert — TODO: datos de la orden y etapas del simulador.

/// Orden de trabajo del taller.
class OrdenTrabajo {
  OrdenTrabajo({
    required this.id,
    required this.placa,
    required this.etapa,
    required this.total,
  });

  int id;
  String placa;

  /// Etapa actual de la reparación (1 a 4).
  int etapa;
  double total;

  /// Lista en memoria (RAM). Se llena desde el simulador de reparación.
  static final List<OrdenTrabajo> listaRAM = [];
}
