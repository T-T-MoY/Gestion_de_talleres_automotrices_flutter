// PARTE DE: Beymar — TODO: formulario para agendar cita (cliente, vehículo, servicio, hora), validación de cupo y lista de citas en RAM.

import 'package:flutter/material.dart';

class CitasTaller extends StatelessWidget {
  const CitasTaller({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Agenda de Citas')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Pantalla: CitasTaller',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'Archivo: lib/screens/citas_taller.dart',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text('Parte de: Beymar', textAlign: TextAlign.center),
              const SizedBox(height: 8),
              const Text(
                'Aquí irá: Formulario para agendar cita (cliente, vehículo, servicio, hora), validación de cupo y lista de citas en RAM',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              OutlinedButton(
                onPressed: () => Navigator.pushNamed(context, '/presupuesto'),
                child: const Text('Cotizar orden'),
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
