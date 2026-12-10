import 'package:flutter/material.dart';

import '../models/cliente.dart';
import '../models/vehiculo.dart';
import 'catalogo_servicios.dart';

const Color _navy = Color(0xFF182230);
const Color _red = Color(0xFFD9381E);
const Color _green = Color(0xFF15803D);
const Color _background = Color(0xFFF7F8FA);
const Color _grey = Color(0xFF6B7280);
const Color _border = Color(0xFFE5E7EB);

class ModulosIntermedia extends StatelessWidget {
  const ModulosIntermedia({super.key});

  void _abrir(BuildContext context, Widget pantalla) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => pantalla),
    );
  }

  Widget _modulo({
    required BuildContext context,
    required String numero,
    required String titulo,
    required String detalle,
    required IconData icono,
    required VoidCallback accion,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: _border),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(14),
        onTap: accion,
        leading: Container(
          width: 45,
          height: 45,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icono, color: color),
        ),
        title: Text(
          titulo,
          style: const TextStyle(
            color: _navy,
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(
            detalle,
            style: const TextStyle(color: _grey, fontSize: 12),
          ),
        ),
        trailing: Text(
          numero,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        title: const Text('Módulos de la Intermedia'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            'ATENCIÓN AL CLIENTE',
            style: TextStyle(
              color: _red,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 7),
          const Text(
            'Servicios del taller',
            style: TextStyle(
              color: _navy,
              fontSize: 25,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 7),
          const Text(
            'Accede al catálogo, administra clientes y consulta '
            'o registra los vehículos del taller.',
            style: TextStyle(color: _grey, fontSize: 13),
          ),
          const SizedBox(height: 24),
          _modulo(
            context: context,
            numero: '01',
            titulo: 'Catálogo de Servicios',
            detalle: 'Consulta precios, categorías y tiempos',
            icono: Icons.build_outlined,
            color: _navy,
            accion: () => _abrir(context, const CatalogoServicios()),
          ),
          _modulo(
            context: context,
            numero: '02',
            titulo: 'Clientes',
            detalle: 'Consulta y registra clientes',
            icono: Icons.people_outline,
            color: _red,
            accion: () => _abrir(context, const _ClientesPage()),
          ),
          _modulo(
            context: context,
            numero: '03',
            titulo: 'Vehículos',
            detalle: 'Consulta y registra vehículos por cliente',
            icono: Icons.directions_car_outlined,
            color: _green,
            accion: () => _abrir(context, const _VehiculosPage()),
          ),
        ],
      ),
    );
  }
}

class _ClientesPage extends StatefulWidget {
  const _ClientesPage();

  @override
  State<_ClientesPage> createState() => _ClientesPageState();
}

class _ClientesPageState extends State<_ClientesPage> {
  String busqueda = '';

  Future<void> _nuevoCliente() async {
    final resultado = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const _FormularioClientePage()),
    );

    if (!mounted) return;

    if (resultado == true) {
      setState(() {
        busqueda = '';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final clientes = Cliente.listaRAM.where((cliente) {
      return cliente.nombre.toLowerCase().contains(busqueda.toLowerCase()) ||
          cliente.ci.contains(busqueda);
    }).toList();

    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(title: const Text('Clientes del Taller')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _nuevoCliente,
        backgroundColor: _red,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.person_add),
        label: const Text('Nuevo cliente'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (valor) {
                setState(() {
                  busqueda = valor;
                });
              },
              decoration: InputDecoration(
                hintText: 'Buscar por nombre o CI',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(13),
                  borderSide: const BorderSide(color: _border),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'CLIENTES REGISTRADOS',
                    style: TextStyle(
                      color: _navy,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
                Text(
                  '${Cliente.listaRAM.length} clientes',
                  style: const TextStyle(color: _grey, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: clientes.isEmpty
                ? const Center(
                    child: Text(
                      'No se encontraron clientes.',
                      style: TextStyle(color: _grey),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 85),
                    itemCount: clientes.length,
                    itemBuilder: (context, index) {
                      final cliente = clientes[index];

                      return Container(
                        margin: const EdgeInsets.only(bottom: 11),
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: _border),
                        ),
                        child: Row(
                          children: [
                            const CircleAvatar(
                              backgroundColor: Color(0xFFE9EEF5),
                              child: Icon(Icons.person, color: _navy),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    cliente.nombre,
                                    style: const TextStyle(
                                      color: _navy,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    'CI: ${cliente.ci}',
                                    style: const TextStyle(
                                      color: _grey,
                                      fontSize: 12,
                                    ),
                                  ),
                                  Text(
                                    'Celular: ${cliente.celular}',
                                    style: const TextStyle(
                                      color: _grey,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _FormularioClientePage extends StatefulWidget {
  const _FormularioClientePage();

  @override
  State<_FormularioClientePage> createState() => _FormularioClientePageState();
}

class _FormularioClientePageState extends State<_FormularioClientePage> {
  final formKey = GlobalKey<FormState>();
  final nombreController = TextEditingController();
  final ciController = TextEditingController();
  final celularController = TextEditingController();

  @override
  void dispose() {
    nombreController.dispose();
    ciController.dispose();
    celularController.dispose();
    super.dispose();
  }

  String? _validarCI(String? valor) {
    final ci = valor?.trim() ?? '';
    if (!RegExp(r'^[0-9]{7,8}$').hasMatch(ci)) {
      return 'El CI debe tener entre 7 y 8 dígitos';
    }
    if (Cliente.listaRAM.any((cliente) => cliente.ci == ci)) {
      return 'Este CI ya está registrado';
    }
    return null;
  }

  void _guardar() {
    if (!formKey.currentState!.validate()) return;

    Cliente.listaRAM.add(
      Cliente(
        nombre: nombreController.text.trim(),
        ci: ciController.text.trim(),
        celular: celularController.text.trim(),
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Cliente registrado correctamente'),
        backgroundColor: _green,
      ),
    );

    Navigator.pop(context, true);
  }

  InputDecoration _decoracion(String etiqueta, IconData icono) {
    return InputDecoration(
      labelText: etiqueta,
      prefixIcon: Icon(icono),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(title: const Text('Nuevo Cliente')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'DATOS DEL CLIENTE',
                style: TextStyle(
                  color: _navy,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: nombreController,
                textCapitalization: TextCapitalization.words,
                decoration: _decoracion(
                  'Nombre completo',
                  Icons.person_outline,
                ),
                validator: (valor) {
                  if (valor == null || valor.trim().isEmpty) {
                    return 'Ingrese el nombre completo';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: ciController,
                keyboardType: TextInputType.number,
                decoration: _decoracion(
                  'Carnet de identidad',
                  Icons.badge_outlined,
                ),
                validator: _validarCI,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: celularController,
                keyboardType: TextInputType.phone,
                decoration: _decoracion(
                  'Número de celular',
                  Icons.phone_outlined,
                ),
                validator: (valor) {
                  if (valor == null ||
                      !RegExp(r'^[0-9]{8}$').hasMatch(valor.trim())) {
                    return 'Ingrese un celular de 8 dígitos';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 25),
              ElevatedButton.icon(
                onPressed: _guardar,
                icon: const Icon(Icons.save_outlined),
                label: const Text('Registrar cliente'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _navy,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _VehiculosPage extends StatefulWidget {
  const _VehiculosPage();

  @override
  State<_VehiculosPage> createState() => _VehiculosPageState();
}

class _VehiculosPageState extends State<_VehiculosPage> {
  Future<void> _nuevoVehiculo() async {
    final resultado = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const _FormularioVehiculoPage()),
    );

    if (!mounted) return;

    if (resultado == true) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(title: const Text('Vehículos Registrados')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _nuevoVehiculo,
        backgroundColor: _green,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Nuevo vehículo'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 85),
        itemCount: Vehiculo.listaRAM.length,
        itemBuilder: (context, index) {
          final vehiculo = Vehiculo.listaRAM[index];
          final propietario = Cliente.listaRAM.where(
            (cliente) => cliente.ci == vehiculo.ciDueno,
          );
          final nombrePropietario = propietario.isEmpty
              ? 'Propietario no encontrado'
              : propietario.first.nombre;

          return Container(
            margin: const EdgeInsets.only(bottom: 13),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: _border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.directions_car,
                      color: _green,
                      size: 25,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        '${vehiculo.marca} ${vehiculo.modelo}',
                        style: const TextStyle(
                          color: _navy,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Text(
                      vehiculo.placa,
                      style: const TextStyle(
                        color: _red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const Divider(height: 24),
                Text(
                  'Propietario: $nombrePropietario',
                  style: const TextStyle(
                    color: _navy,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Año: ${vehiculo.anio}',
                  style: const TextStyle(color: _grey, fontSize: 12),
                ),
                Text(
                  'Kilometraje: ${vehiculo.km} km',
                  style: const TextStyle(color: _grey, fontSize: 12),
                ),
                Text(
                  'CI del propietario: ${vehiculo.ciDueno}',
                  style: const TextStyle(color: _grey, fontSize: 12),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _FormularioVehiculoPage extends StatefulWidget {
  const _FormularioVehiculoPage();

  @override
  State<_FormularioVehiculoPage> createState() =>
      _FormularioVehiculoPageState();
}

class _FormularioVehiculoPageState extends State<_FormularioVehiculoPage> {
  static const String _opcionOtra = 'Otra...';

  static const Map<String, List<String>> _catalogoVehiculos = {
    'Toyota': [
      'Corolla',
      'Hilux',
      'RAV4',
      'Yaris',
      'Caldina',
      'Probox',
      _opcionOtra,
    ],
    'Suzuki': [
      'Vitara',
      'Swift',
      'Grand Vitara',
      'Alto',
      'Jimny',
      _opcionOtra,
    ],
    'Nissan': [
      'Versa',
      'Sentra',
      'Frontier',
      'X-Trail',
      'Kicks',
      _opcionOtra,
    ],
    'Hyundai': [
      'Tucson',
      'Accent',
      'Santa Fe',
      'Creta',
      'Elantra',
      _opcionOtra,
    ],
    'Kia': [
      'Sportage',
      'Rio',
      'Picanto',
      'Sorento',
      'Cerato',
      _opcionOtra,
    ],
    'Chevrolet': ['Tracker', 'Onix', 'Sail', 'Captiva', _opcionOtra],
    'Mitsubishi': ['L200', 'Montero', 'Outlander', 'ASX', _opcionOtra],
    _opcionOtra: [_opcionOtra],
  };

  final formKey = GlobalKey<FormState>();
  Cliente? duenoSeleccionado =
      Cliente.listaRAM.isNotEmpty ? Cliente.listaRAM.first : null;

  String _marcaSeleccionada = 'Toyota';
  String _modeloSeleccionado = 'Corolla';

  final placaController = TextEditingController();
  final marcaManualController = TextEditingController();
  final modeloManualController = TextEditingController();
  final anioController = TextEditingController();
  final kmController = TextEditingController();

  bool get _esMarcaManual => _marcaSeleccionada == _opcionOtra;
  bool get _esModeloManual =>
      _esMarcaManual || _modeloSeleccionado == _opcionOtra;

  List<String> get _modelosDisponibles =>
      _catalogoVehiculos[_marcaSeleccionada] ?? [_opcionOtra];

  @override
  void dispose() {
    placaController.dispose();
    marcaManualController.dispose();
    modeloManualController.dispose();
    anioController.dispose();
    kmController.dispose();
    super.dispose();
  }

  String? _validarPlaca(String? valor) {
    final placa = valor?.trim().toUpperCase() ?? '';
    if (placa.isEmpty) return 'Ingrese la placa del vehículo';
    if (!RegExp(r'^[A-Z0-9-]{4,10}$').hasMatch(placa)) {
      return 'Placa inválida (ej. 4821-KLP)';
    }
    if (Vehiculo.listaRAM.any((v) => v.placa.toUpperCase() == placa)) {
      return 'Ya existe un vehículo con esta placa';
    }
    return null;
  }

  void _guardar() {
    if (!formKey.currentState!.validate() || duenoSeleccionado == null) return;

    final marcaFinal = _esMarcaManual
        ? marcaManualController.text.trim()
        : _marcaSeleccionada;
    final modeloFinal = _esModeloManual
        ? modeloManualController.text.trim()
        : _modeloSeleccionado;

    Vehiculo.listaRAM.add(
      Vehiculo(
        placa: placaController.text.trim().toUpperCase(),
        marca: marcaFinal,
        modelo: modeloFinal,
        anio: int.parse(anioController.text.trim()),
        km: int.parse(kmController.text.trim()),
        ciDueno: duenoSeleccionado!.ci,
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Vehículo registrado correctamente'),
        backgroundColor: _green,
      ),
    );

    Navigator.pop(context, true);
  }

  InputDecoration _decoracion(String etiqueta, IconData icono) {
    return InputDecoration(
      labelText: etiqueta,
      prefixIcon: Icon(icono),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sinClientes = Cliente.listaRAM.isEmpty;

    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        title: const Text('Nuevo Vehículo'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'DATOS DEL VEHÍCULO',
                style: TextStyle(
                  color: _navy,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<Cliente>(
                initialValue: duenoSeleccionado,
                isExpanded: true,
                decoration: _decoracion(
                  'Dueño registrado',
                  Icons.person_outline,
                ),
                items: Cliente.listaRAM
                    .map(
                      (c) => DropdownMenuItem<Cliente>(
                        value: c,
                        child: Text(
                          '${c.nombre} (CI ${c.ci})',
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    )
                    .toList(),
                onChanged: sinClientes
                    ? null
                    : (cliente) => setState(() => duenoSeleccionado = cliente),
                validator: (valor) =>
                    valor == null ? 'Seleccione un dueño registrado' : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: placaController,
                textCapitalization: TextCapitalization.characters,
                decoration: _decoracion(
                  'Placa (Ej. 4821-KLP)',
                  Icons.pin_outlined,
                ),
                validator: _validarPlaca,
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                initialValue: _marcaSeleccionada,
                isExpanded: true,
                decoration: _decoracion(
                  'Marca',
                  Icons.directions_car_outlined,
                ),
                items: _catalogoVehiculos.keys
                    .map(
                      (marca) => DropdownMenuItem<String>(
                        value: marca,
                        child: Text(marca),
                      ),
                    )
                    .toList(),
                onChanged: (nuevaMarca) {
                  if (nuevaMarca == null) return;
                  setState(() {
                    _marcaSeleccionada = nuevaMarca;
                    _modeloSeleccionado = _modelosDisponibles.first;
                  });
                },
              ),
              if (_esMarcaManual) ...[
                const SizedBox(height: 14),
                TextFormField(
                  controller: marcaManualController,
                  textCapitalization: TextCapitalization.words,
                  decoration: _decoracion(
                    'Escribe la marca',
                    Icons.edit_outlined,
                  ),
                  validator: (valor) => (valor == null || valor.trim().isEmpty)
                      ? 'Ingrese el nombre de la marca'
                      : null,
                ),
              ],
              if (!_esMarcaManual) ...[
                const SizedBox(height: 14),
                DropdownButtonFormField<String>(
                  key: ValueKey('modelo-$_marcaSeleccionada'),
                  initialValue: _modeloSeleccionado,
                  isExpanded: true,
                  decoration: _decoracion(
                    'Modelo',
                    Icons.commute_outlined,
                  ),
                  items: _modelosDisponibles
                      .map(
                        (modelo) => DropdownMenuItem<String>(
                          value: modelo,
                          child: Text(modelo),
                        ),
                      )
                      .toList(),
                  onChanged: (nuevoModelo) {
                    if (nuevoModelo == null) return;
                    setState(() => _modeloSeleccionado = nuevoModelo);
                  },
                ),
              ],
              if (_esModeloManual) ...[
                const SizedBox(height: 14),
                TextFormField(
                  controller: modeloManualController,
                  textCapitalization: TextCapitalization.words,
                  decoration: _decoracion(
                    'Escribe el modelo',
                    Icons.edit_outlined,
                  ),
                  validator: (valor) => (valor == null || valor.trim().isEmpty)
                      ? 'Ingrese el nombre del modelo'
                      : null,
                ),
              ],
              const SizedBox(height: 14),
              TextFormField(
                controller: anioController,
                keyboardType: TextInputType.number,
                decoration: _decoracion(
                  'Año',
                  Icons.calendar_today_outlined,
                ),
                validator: (valor) {
                  final anio = int.tryParse(valor?.trim() ?? '');
                  if (anio == null || anio < 1886 || anio > 2027) {
                    return 'El año debe estar entre 1886 y 2027';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: kmController,
                keyboardType: TextInputType.number,
                decoration: _decoracion(
                  'Kilometraje',
                  Icons.speed_outlined,
                ),
                validator: (valor) {
                  final km = int.tryParse(valor?.trim() ?? '');
                  if (km == null || km < 0) {
                    return 'Ingrese un kilometraje válido';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: sinClientes ? null : _guardar,
                icon: const Icon(Icons.save_outlined),
                label: const Text('Registrar vehículo'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _navy,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}