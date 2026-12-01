// PARTE DE: Cristhian — TODO: ingresos totales, ingresos por tipo de servicio, servicio líder y repuesto más usado.

import 'package:flutter/material.dart';

class ReportesTaller extends StatelessWidget {
  const ReportesTaller({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reportes y Estadísticas')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Pantalla: ReportesTaller',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'Archivo: lib/screens/reportes_taller.dart',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text('Parte de: Cristhian', textAlign: TextAlign.center),
              const SizedBox(height: 8),
              const Text(
                'Aquí irá: Ingresos totales, ingresos por tipo de servicio, servicio líder y repuesto más usado',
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
