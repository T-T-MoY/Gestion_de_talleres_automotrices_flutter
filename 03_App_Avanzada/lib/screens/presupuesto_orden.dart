// PARTE DE: Richy — TODO: mano de obra + repuestos usados, descuento y total estimado.

import 'package:flutter/material.dart';

class PresupuestoOrden extends StatelessWidget {
  const PresupuestoOrden({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Presupuesto de Orden')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Pantalla: PresupuestoOrden',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'Archivo: lib/screens/presupuesto_orden.dart',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text('Parte de: Richy', textAlign: TextAlign.center),
              const SizedBox(height: 8),
              const Text(
                'Aquí irá: Mano de obra + repuestos usados, descuento y total estimado',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              OutlinedButton(
                onPressed: () => Navigator.pushNamed(context, '/simulador'),
                child: const Text('Aprobar e iniciar reparación'),
              ),
              const SizedBox(height: 12),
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
