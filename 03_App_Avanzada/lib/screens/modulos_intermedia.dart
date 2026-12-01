// PARTE DE: Limbert — TODO: enlazar las pantallas de la app intermedia

import 'package:flutter/material.dart';

class ModulosIntermedia extends StatelessWidget {
  const ModulosIntermedia({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Módulos de la Intermedia')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Pantalla: ModulosIntermedia',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'Archivo: lib/screens/modulos_intermedia.dart',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text('Parte de: Limbert', textAlign: TextAlign.center),
              const SizedBox(height: 8),
              const Text(
                'Aquí irá: acceso a Catálogo de Servicios, Clientes y Vehículos copiados de la app intermedia (se integra en la versión final)',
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
