class Repuesto {
  Repuesto({
    required this.nombre,
    required this.precio,
    required this.stock,
    this.serviciosAsociados = const [],
  });

  String nombre;
  double precio;
  int stock;

  /// Nombres de los servicios que utilizan este repuesto.
  List<String> serviciosAsociados;

  static final List<Repuesto> listaRAM = [
    Repuesto(
      nombre: 'Aceite sintético 4L',
      precio: 140.0,
      stock: 11,
      serviciosAsociados: ['Cambio de aceite y filtro'],
    ),
    Repuesto(
      nombre: 'Filtro de aceite 10W-40',
      precio: 45.0,
      stock: 14,
      serviciosAsociados: ['Cambio de aceite y filtro'],
    ),
    Repuesto(
      nombre: 'Pastillas de freno',
      precio: 160.0,
      stock: 2,
      serviciosAsociados: ['Revisión y cambio de frenos'],
    ),
    Repuesto(
      nombre: 'Bujías Iridium',
      precio: 90.0,
      stock: 8,
      serviciosAsociados: ['Cambio de bujías'],
    ),
    Repuesto(
      nombre: 'Batería 12V Libre Mant.',
      precio: 310.0,
      stock: 3,
      serviciosAsociados: ['Reemplazo de batería'],
    ),
    Repuesto(
      nombre: 'Kit correa de distribución',
      precio: 380.0,
      stock: 2,
      serviciosAsociados: ['Cambio de correa de distribución'],
    ),
    Repuesto(
      nombre: 'Gas refrigerante R134a + filtro',
      precio: 95.0,
      stock: 5,
      serviciosAsociados: ['Revisión de aire acondicionado'],
    ),
    Repuesto(
      nombre: 'Microfiltros de inyector',
      precio: 60.0,
      stock: 0, // Agotado a propósito para probar el bloqueo visual
      serviciosAsociados: ['Limpieza de inyectores'],
    ),
  ];

  bool get agotado => stock <= 0;

  bool get stockBajo => stock > 0 && stock <= 3;

  double get valorizacion => precio * stock;

  static double get valorTotal {
    return listaRAM.fold<double>(
      0.0,
      (total, repuesto) => total + repuesto.valorizacion,
    );
  }

  static int get totalAlertas {
    return listaRAM.where((repuesto) => repuesto.stock <= 3).length;
  }

  static int get totalUnidades {
    return listaRAM.fold<int>(
      0,
      (total, repuesto) => total + repuesto.stock,
    );
  }
}