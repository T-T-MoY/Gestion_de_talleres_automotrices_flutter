class Cliente {
  Cliente({
    required this.nombre,
    required this.ci,
    required this.celular,
  });

  String nombre;
  String ci;
  String celular;

  static final List<Cliente> listaRAM = [
    Cliente(
      nombre: 'Carlos Mamani Quispe',
      ci: '8451290',
      celular: '71548920',
    ),
    Cliente(
      nombre: 'Lucía Condori Flores',
      ci: '9120441',
      celular: '76219034',
    ),
    Cliente(
      nombre: 'Marco Antonio Pérez',
      ci: '7045123',
      celular: '78945612',
    ),
  ];
}
