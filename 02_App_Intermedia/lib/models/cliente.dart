// PARTE DE: Damaris — TODO: lista inicial de clientes en RAM + agregar.

/// Cliente registrado en el taller.
class Cliente {
  Cliente({
    required this.nombre,
    required this.ci,
    required this.celular,
  });

  String nombre;
  String ci;
  String celular;

  /// Lista en memoria (RAM). Se llena desde el formulario de cliente.
  static final List<Cliente> listaRAM = [];
}
