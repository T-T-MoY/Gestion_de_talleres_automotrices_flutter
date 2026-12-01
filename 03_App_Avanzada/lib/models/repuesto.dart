// PARTE DE: Damaris — TODO: 4 repuestos de ejemplo en RAM.

/// Repuesto del inventario del taller.
class Repuesto {
  Repuesto({
    required this.nombre,
    required this.precio,
    required this.stock,
  });

  String nombre;
  double precio;
  int stock;

  /// Lista en memoria (RAM). Se llena desde el inventario de repuestos.
  static final List<Repuesto> listaRAM = [];
}
