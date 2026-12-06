import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/cliente.dart';

const Color _apexNavy = Color(0xFF182230);
const Color _apexRed = Color(0xFFD9381E);
const Color _apexGreen = Color(0xFF15803D);
const Color _apexBackground = Color(0xFFF7F8FA);
const Color _grisTexto = Color(0xFF6B7280);
const Color _grisBorde = Color(0xFFE5E7EB);

class FormularioCliente extends StatefulWidget {
  const FormularioCliente({super.key});

  @override
  State<FormularioCliente> createState() =>
      _FormularioClienteState();
}

class _FormularioClienteState extends State<FormularioCliente> {
  final _formKey = GlobalKey<FormState>();

  final _nombreController = TextEditingController();
  final _ciController = TextEditingController();
  final _celularController = TextEditingController();

  @override
  void dispose() {
    _nombreController.dispose();
    _ciController.dispose();
    _celularController.dispose();
    super.dispose();
  }

  String? _validarNombre(String? valor) {
    if (valor == null || valor.trim().isEmpty) {
      return 'Ingrese el nombre completo';
    }

    return null;
  }
  
  String? _validarCI(String? valor) {
    final ci = valor?.trim() ?? '';

    if (ci.isEmpty) {
      return 'Ingrese el carnet de identidad';
    }

    if (!RegExp(r'^[0-9]{7,8}$').hasMatch(ci)) {
      return 'El CI debe tener entre 7 y 8 dígitos';
    }

    final existe = Cliente.listaRAM.any(
      (cliente) => cliente.ci == ci,
    );

    if (existe) {
      return 'Ya existe un cliente con este CI';
    }

    return null;
  }

  String? _validarCelular(String? valor) {
    final celular = valor?.trim() ?? '';

    if (celular.isEmpty) {
      return 'Ingrese el número de celular';
    }

    if (!RegExp(r'^[0-9]{8}$').hasMatch(celular)) {
      return 'El celular debe tener 8 dígitos';
    }

    return null;
  }

  void _guardarCliente() {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) {
      return;
    }

    final nuevoCliente = Cliente(
      nombre: _nombreController.text.trim(),
      ci: _ciController.text.trim(),
      celular: _celularController.text.trim(),
    );

    Cliente.listaRAM.add(nuevoCliente);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Cliente registrado correctamente'),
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
        borderSide: const BorderSide(
          color: _apexNavy,
          width: 1.5,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _apexRed),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: _apexRed,
          width: 1.5,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _apexBackground,
      appBar: AppBar(
        title: const Text('Nuevo Cliente'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: _apexNavy,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Column(
                    children: [
                      Icon(
                        Icons.person_add_alt_1_outlined,
                        color: Colors.white,
                        size: 45,
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Registro de cliente',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Complete los datos del propietario',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'DATOS PERSONALES',
                  style: TextStyle(
                    color: _apexNavy,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _nombreController,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  decoration: _decoracion(
                    etiqueta: 'Nombre completo',
                    ejemplo: 'Ej. Juan Pérez Mamani',
                    icono: Icons.person_outline,
                  ),
                  validator: _validarNombre,
                ),
                const SizedBox(height: 18),
                TextFormField(
                  controller: _ciController,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(8),
                  ],
                  decoration: _decoracion(
                    etiqueta: 'Carnet de identidad',
                    ejemplo: '7 u 8 dígitos',
                    icono: Icons.badge_outlined,
                  ),
                  validator: _validarCI,
                ),
                const SizedBox(height: 18),
                TextFormField(
                  controller: _celularController,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.done,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(8),
                  ],
                  decoration: _decoracion(
                    etiqueta: 'Número de celular',
                    ejemplo: 'Ej. 71234567',
                    icono: Icons.phone_outlined,
                  ),
                  validator: _validarCelular,
                ),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: _grisBorde),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        color: _apexNavy,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Todos los campos son obligatorios. '
                          'El CI no puede estar repetido.',
                          style: TextStyle(
                            color: _grisTexto,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: _guardarCliente,
                  icon: const Icon(Icons.save_outlined),
                  label: const Text('Registrar cliente'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _apexNavy,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      vertical: 17,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: _apexNavy,
                    padding: const EdgeInsets.symmetric(
                      vertical: 16,
                    ),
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
      ),
    );
  }
}
