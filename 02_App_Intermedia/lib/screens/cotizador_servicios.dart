// PARTE DE: Richy — TODO: migrar ScreenPrecios (checkboxes, combo de 3 o más trabajos con 10% y Limpiar).

import 'package:flutter/material.dart';

const Color _apexNavy = Color(0xFF182230);
const Color _apexRed = Color(0xFFD9381E);
const Color _grisTexto = Color(0xFF6B7280);

class CotizadorServicios extends StatelessWidget {
  const CotizadorServicios({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tarifario y Cotizador')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 110,
                height: 110,
                decoration: const BoxDecoration(
                  color: _apexNavy,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.calculate_outlined,
                  size: 52,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 22),
              const Text(
                'Pantalla: CotizadorServicios',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: _apexNavy,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Archivo: lib/screens/cotizador_servicios.dart',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: _grisTexto),
              ),
              const SizedBox(height: 18),
              const Text(
                '👤 Parte de: Richy',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: _apexRed,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Aquí irá: Migración de ScreenPrecios: checkboxes, combo ≥3 trabajos con 10% de descuento y botón Limpiar',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.45,
                  color: Color(0xFF374151),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
