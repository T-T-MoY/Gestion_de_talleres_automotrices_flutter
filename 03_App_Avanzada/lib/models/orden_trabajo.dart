class OrdenTrabajo {
  OrdenTrabajo({
    required this.id,
    required this.placa,
    required this.etapa,
    required this.total,
    this.servicioNombre = 'Mantenimiento General',
    List<String>? repuestosUsados,
  })  : assert(etapa >= 1 && etapa <= 4, 'La etapa debe estar entre 1 y 4.'),
        repuestosUsados = repuestosUsados ?? [];

  String id;
  String placa;
  int etapa;
  double total;
  String servicioNombre;
  List<String> repuestosUsados;

  static final List<OrdenTrabajo> listaRAM = [
    OrdenTrabajo(
      id: 'ORD-001',
      placa: '4821-KLP',
      etapa: 4, // Ya está finalizada
      total: 346.0,
      servicioNombre: 'Cambio de aceite y filtro',
      repuestosUsados: ['Aceite sintético 4L', 'Filtro de aceite 10W-40'],
    ),
    OrdenTrabajo(
      id: 'ORD-002',
      placa: '5190-TBN',
      etapa: 2, // Está en diagnóstico
      total: 291.0,
      servicioNombre: 'Revisión y cambio de frenos',
      repuestosUsados: ['Pastillas de freno'],
    ),
  ];
}