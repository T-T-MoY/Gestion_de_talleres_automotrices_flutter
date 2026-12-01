// PARTE DE: Limbert — TODO: etapas de la reparación (1. Recepción, 2. Diagnóstico, 3. Trabajo, 4. Control de calidad), barra de progreso y botón Avanzar etapa.

import 'package:flutter/material.dart';

class SimuladorReparacion extends StatelessWidget {
  const SimuladorReparacion({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simulador de Reparación')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Pantalla: SimuladorReparacion',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'Archivo: lib/screens/simulador_reparacion.dart',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text('Parte de: Limbert', textAlign: TextAlign.center),
              const SizedBox(height: 8),
              const Text(
                'Aquí irá: Etapas de la reparación (1. Recepción, 2. Diagnóstico, 3. Trabajo, 4. Control de calidad), barra de progreso y botón Avanzar etapa',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              OutlinedButton(
                onPressed: () => Navigator.pushNamed(context, '/reportes'),
                child: const Text('Ver reporte de ingresos'),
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
