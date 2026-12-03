import 'package:flutter/material.dart';

const Color _apexNavy = Color(0xFF182230);
const Color _apexGreen = Color(0xFF15803D);
const Color _apexBackground = Color(0xFFF7F8FA);
const Color _grisTexto = Color(0xFF6B7280);
const Color _grisBorde = Color(0xFFE5E7EB);

class ModulosIntermedia extends StatelessWidget {
  const ModulosIntermedia({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _apexBackground,
      appBar: AppBar(title: const Text('Servicios del Taller')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            'Atención al cliente',
            style: TextStyle(
              color: _apexNavy,
              fontSize: 24,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Accesos rápidos para el trabajo diario del taller.',
            style: TextStyle(color: _grisTexto, fontSize: 13),
          ),
          const SizedBox(height: 20),
          const _ModuloIntermedio(
            icono: Icons.build_outlined,
            titulo: 'Catálogo de Servicios',
            detalle: 'Precios y tiempos de atención',
            numero: '01',
          ),
          const _ModuloIntermedio(
            icono: Icons.people_outline,
            titulo: 'Clientes',
            detalle: 'Datos de contacto y visitas',
            numero: '02',
          ),
          const _ModuloIntermedio(
            icono: Icons.directions_car_outlined,
            titulo: 'Vehículos',
            detalle: 'Vehículos asociados a cada cliente',
            numero: '03',
          ),
          const SizedBox(height: 20),
          OutlinedButton(
            onPressed: () => Navigator.pop(context),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: const Text('Volver al inicio'),
          ),
        ],
      ),
    );
  }
}

class _ModuloIntermedio extends StatelessWidget {
  const _ModuloIntermedio({
    required this.icono,
    required this.titulo,
    required this.detalle,
    required this.numero,
  });

  final IconData icono;
  final String titulo;
  final String detalle;
  final String numero;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _grisBorde),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: _apexNavy.withValues(alpha: 0.07),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(icono, color: _apexNavy, size: 21),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titulo,
                  style: const TextStyle(
                    color: _apexNavy,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  detalle,
                  style: const TextStyle(color: _grisTexto, fontSize: 11),
                ),
              ],
            ),
          ),
          Text(
            numero,
            style: const TextStyle(
              color: _apexGreen,
              fontSize: 12,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
