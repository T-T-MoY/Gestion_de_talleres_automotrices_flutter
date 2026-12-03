import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/cliente.dart';
import '../models/vehiculo.dart';

const Color _apexNavy = Color(0xFF182230);
const Color _apexRed = Color(0xFFD9381E);
const Color _apexGreen = Color(0xFF15803D);
const Color _grisTexto = Color(0xFF6B7280);
const Color _grisBorde = Color(0xFFE5E7EB);

class FormularioVehiculo extends StatefulWidget {
  const FormularioVehiculo({super.key});

  @override
  State<FormularioVehiculo> createState() => _FormularioVehiculoState();
}

class _FormularioVehiculoState extends State<FormularioVehiculo> {
  final _formKey = GlobalKey<FormState>();
  final _placaController = TextEditingController();
  final _marcaController = TextEditingController();
  final _modeloController = TextEditingController();
  final _anioController = TextEditingController(
    text: DateTime.now().year.toString(),
  );
  final _kmController = TextEditingController();

  String? _ciDuenoSeleccionado = Cliente.listaRAM.isEmpty
      ? null
      : Cliente.listaRAM.first.ci;

  @override
  void dispose() {
    _placaController.dispose();
    _marcaController.dispose();
    _modeloController.dispose();
    _anioController.dispose();
    _kmController.dispose();
    super.dispose();
  }

  String? _validarPlaca(String? valor) {
    final placa = valor?.trim().toUpperCase() ?? '';
    if (placa.isEmpty) {
      return 'Ingrese la placa del vehículo';
    }

    if (Vehiculo.listaRAM.any(
      (vehiculo) => vehiculo.placa.toUpperCase() == placa,
    )) {
      return 'Ya existe un vehículo con esta placa';
    }

    return null;
  }

  String? _validarTexto(String? valor, String campo) {
    if (valor == null || valor.trim().isEmpty) {
      return 'Ingrese $campo';
    }
    return null;
  }

  String? _validarAnio(String? valor) {
    final anio = int.tryParse(valor ?? '');
    if (anio == null) {
      return 'Ingrese un año válido';
    }
    if (anio < 1886 || anio > DateTime.now().year + 1) {
      return 'El año debe estar entre 1886 y ${DateTime.now().year + 1}';
    }
    return null;
  }

  String? _validarKilometraje(String? valor) {
    final kilometraje = int.tryParse(valor ?? '');
    if (kilometraje == null || kilometraje < 0) {
      return 'Ingrese un kilometraje válido';
    }
    return null;
  }

  String? _validarDueno(String? ci) {
    if (ci == null || !Cliente.listaRAM.any((cliente) => cliente.ci == ci)) {
      return 'Seleccione un dueño registrado';
    }
    return null;
  }

  void _guardarVehiculo() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) {
      return;
    }

    Vehiculo.listaRAM.add(
      Vehiculo(
        placa: _placaController.text.trim().toUpperCase(),
        marca: _marcaController.text.trim(),
        modelo: _modeloController.text.trim(),
        anio: int.parse(_anioController.text),
        km: int.parse(_kmController.text),
        ciDueno: _ciDuenoSeleccionado!,
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Vehículo vinculado correctamente'),
        backgroundColor: _apexGreen,
      ),
    );
    Navigator.pop(context, true);
  }

  InputDecoration _decoracion({
    required String etiqueta,
    required String ejemplo,
    required IconData icono,
  }) {
    return InputDecoration(
      labelText: etiqueta,
      hintText: ejemplo,
      prefixIcon: Icon(icono, color: _grisTexto),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _grisBorde),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _grisBorde),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _apexNavy, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _apexRed),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _apexRed, width: 1.5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hayClientes = Cliente.listaRAM.isNotEmpty;

    return Scaffold(
      appBar: AppBar(title: const Text('Nuevo Vehículo')),
      backgroundColor: const Color(0xFFF7F8FA),
      body: SafeArea(
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: _apexNavy,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Column(
                  children: [
                    Icon(
                      Icons.directions_car_outlined,
                      color: Colors.white,
                      size: 42,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Vincular vehículo a un cliente',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              DropdownButtonFormField<String>(
                initialValue: _ciDuenoSeleccionado,
                isExpanded: true,
                decoration: _decoracion(
                  etiqueta: 'Dueño registrado',
                  ejemplo: 'Seleccione un cliente',
                  icono: Icons.person_outline,
                ),
                items: Cliente.listaRAM
                    .map(
                      (cliente) => DropdownMenuItem(
                        value: cliente.ci,
                        child: Text(
                          '${cliente.nombre} (CI ${cliente.ci})',
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    )
                    .toList(),
                onChanged: hayClientes
                    ? (ci) => setState(() {
                        _ciDuenoSeleccionado = ci;
                      })
                    : null,
                validator: _validarDueno,
              ),
              if (!hayClientes) ...[
                const SizedBox(height: 8),
                const Text(
                  'Registra primero un cliente para poder vincular un vehículo.',
                  style: TextStyle(color: _apexRed, fontSize: 12),
                ),
              ],
              const SizedBox(height: 16),
              TextFormField(
                key: const ValueKey('vehiculo-placa'),
                controller: _placaController,
                textCapitalization: TextCapitalization.characters,
                textInputAction: TextInputAction.next,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9-]')),
                  LengthLimitingTextInputFormatter(10),
                ],
                decoration: _decoracion(
                  etiqueta: 'Placa',
                  ejemplo: 'Ej. 4821-KLP',
                  icono: Icons.pin_outlined,
                ),
                validator: _validarPlaca,
              ),
              const SizedBox(height: 16),
              TextFormField(
                key: const ValueKey('vehiculo-marca'),
                controller: _marcaController,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                decoration: _decoracion(
                  etiqueta: 'Marca',
                  ejemplo: 'Ej. Toyota',
                  icono: Icons.directions_car_outlined,
                ),
                validator: (valor) => _validarTexto(valor, 'la marca'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                key: const ValueKey('vehiculo-modelo'),
                controller: _modeloController,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                decoration: _decoracion(
                  etiqueta: 'Modelo',
                  ejemplo: 'Ej. Corolla',
                  icono: Icons.car_repair_outlined,
                ),
                validator: (valor) => _validarTexto(valor, 'el modelo'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                key: const ValueKey('vehiculo-anio'),
                controller: _anioController,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(4),
                ],
                decoration: _decoracion(
                  etiqueta: 'Año',
                  ejemplo: 'Ej. 2022',
                  icono: Icons.calendar_today_outlined,
                ),
                validator: _validarAnio,
              ),
              const SizedBox(height: 16),
              TextFormField(
                key: const ValueKey('vehiculo-kilometraje'),
                controller: _kmController,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(7),
                ],
                decoration: _decoracion(
                  etiqueta: 'Kilometraje',
                  ejemplo: 'Ej. 28500',
                  icono: Icons.speed_outlined,
                ),
                validator: _validarKilometraje,
              ),
              const SizedBox(height: 22),
              ElevatedButton.icon(
                onPressed: hayClientes ? _guardarVehiculo : null,
                icon: const Icon(Icons.link),
                label: const Text('Registrar vehículo'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _apexNavy,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  foregroundColor: _apexNavy,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  side: const BorderSide(color: _apexNavy),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text('Cancelar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
