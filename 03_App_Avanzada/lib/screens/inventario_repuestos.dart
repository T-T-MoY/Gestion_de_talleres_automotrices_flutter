// PARTE DE: Damaris — TODO: lista de repuestos con stock, botones - / +, alerta de stock bajo y valorización total.

import 'package:flutter/material.dart';

class InventarioRepuestos extends StatelessWidget {
  const InventarioRepuestos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inventario de Repuestos')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Pantalla: InventarioRepuestos',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'Archivo: lib/screens/inventario_repuestos.dart',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text('Parte de: Damaris', textAlign: TextAlign.center),
              const SizedBox(height: 8),
              const Text(
                'Aquí irá: Lista de repuestos con stock, botones - / +, alerta de stock bajo y valorización total',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Volver'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
