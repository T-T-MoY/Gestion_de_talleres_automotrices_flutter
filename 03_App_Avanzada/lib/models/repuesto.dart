class Repuesto {
  Repuesto({
    required this.nombre,
    required this.precio,
    required this.stock,
  });

  String nombre;
  double precio;
  int stock;

  static final List<Repuesto> listaRAM = [
    Repuesto(
      nombre: 'Pastillas de freno',
      precio: 160.0,
      stock: 2,
    ),
    Repuesto(
      nombre: 'Filtro de aceite 10W-40',
      precio: 45.0,
      stock: 14,
    ),
    Repuesto(
      nombre: 'Bujías Iridium',
      precio: 190.0,
      stock: 8,
    ),
    Repuesto(
      nombre: 'Aceite sintético 4L',
      precio: 140.0,
      stock: 11,
    ),
  ];

  bool get stockBajo => stock <= 3;

  double get valorizacion => precio * stock;

  static double get valorTotal {
    return listaRAM.fold<double>(
      0.0,
      (total, repuesto) => total + repuesto.valorizacion,
    );
  }

  static int get totalAlertas {
    return listaRAM.where(
      (repuesto) => repuesto.stockBajo,
    ).length;
  }

  static int get totalUnidades {
    return listaRAM.fold<int>(
      0,
      (total, repuesto) => total + repuesto.stock,
    );
  }
}
