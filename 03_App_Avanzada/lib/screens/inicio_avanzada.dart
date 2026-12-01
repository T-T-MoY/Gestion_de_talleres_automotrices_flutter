// PARTE DE: José Favio — TODO: 4 indicadores (KPIs), tarjeta del auto en taller y botones de navegación.

import 'package:flutter/material.dart';

class InicioAvanzada extends StatelessWidget {
  const InicioAvanzada({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Apex Auto Care - Avanzada')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Pantalla: InicioAvanzada', textAlign: TextAlign.center),
            const SizedBox(height: 8),
            const Text(
              'Archivo: lib/screens/inicio_avanzada.dart',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            const Text('Parte de: José Favio', textAlign: TextAlign.center),
            const SizedBox(height: 8),
            const Text(
              'Aquí irá: 4 indicadores (KPIs), tarjeta del auto en taller y botones de navegación',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            OutlinedButton(
              onPressed: () => Navigator.pushNamed(context, '/citas'),
              child: const Text('01  Agenda de Citas'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => Navigator.pushNamed(context, '/repuestos'),
              child: const Text('02  Inventario de Repuestos'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => Navigator.pushNamed(context, '/simulador'),
              child: const Text('03  Simulador de Reparación'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => Navigator.pushNamed(context, '/reportes'),
              child: const Text('04  Reportes y Estadísticas'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => Navigator.pushNamed(context, '/intermedia'),
              child: const Text('05  Catálogo • Clientes • Autos (Intermedia)'),
            ),
          ],
        ),
      ),
    );
  }
}
