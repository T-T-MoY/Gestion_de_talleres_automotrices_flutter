import 'package:flutter/material.dart';

import '../models/cita.dart';

const Color _apexNavy = Color(0xFF182230);
const Color _apexNavyLight = Color(0xFF243449);
const Color _apexRed = Color(0xFFD9381E);
const Color _apexGreen = Color(0xFF15803D);
const Color _fondoSuave = Color(0xFFF7F8FA);
const Color _grisTexto = Color(0xFF6B7280);
const Color _grisBorde = Color(0xFFE5E7EB);

class PresupuestoOrden extends StatelessWidget {
  const PresupuestoOrden({super.key});

  @override
  Widget build(BuildContext context) {
    final argumentos = ModalRoute.of(context)?.settings.arguments;
    final cita = argumentos is Cita ? argumentos : null;

    return Scaffold(
      backgroundColor: _fondoSuave,
      appBar: AppBar(
        backgroundColor: _apexNavy,
        foregroundColor: Colors.white,
        surfaceTintColor: _apexNavy,
        elevation: 0,
        centerTitle: true,
        leadingWidth: 86,
        leading: Padding(
          padding: const EdgeInsets.only(left: 10, top: 8, bottom: 8),
          child: InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: () => Navigator.pop(context),
            child: Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.arrow_back_ios_new, size: 12, color: Colors.white),
                  SizedBox(width: 4),
                  Text(
                    'Citas',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        title: const Text(
          'Presupuesto de Orden',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. Tarjeta de orden y cliente frecuente
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFF0FDF4),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: _apexGreen, width: 1.4),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    cita == null
                        ? 'ORDEN #014 • CLIENTE FRECUENTE'
                        : 'CITA • ${cita.cliente}',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                      color: _apexGreen,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    cita == null
                        ? 'Toyota Corolla (4821-KLP)'
                        : '${cita.vehiculo} (${cita.placa})',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: _apexNavy,
                    ),
                  ),
                  if (cita != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      'Servicio: ${cita.servicio} • ${cita.hora}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: _grisTexto,
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 16),

            // 2. Mano de obra (Servicios)
            const Text(
              'Mano de obra (Servicios):',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: _grisTexto,
              ),
            ),
            const SizedBox(height: 8),
            const _ItemPresupuestoVisual(
              titulo: 'Cambio de aceite + Frenos',
              monto: 'Bs. 400',
            ),

            const SizedBox(height: 14),

            // 3. Repuestos
            const Text(
              'Repuestos:',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: _grisTexto,
              ),
            ),
            const SizedBox(height: 8),
            const _ItemPresupuestoVisual(
              titulo: 'Filtro de aceite 10W-40 (×1)',
              monto: 'Bs. 45',
            ),
            const SizedBox(height: 8),
            const _ItemPresupuestoVisual(
              titulo: 'Pastillas de freno del. (×1)',
              monto: 'Bs. 160',
            ),

            const SizedBox(height: 14),

            // 4. Descuento cliente frecuente
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFF0FDF4),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _apexGreen, width: 1.2),
              ),
              child: const Row(
                children: [
                  Icon(Icons.check_box, size: 20, color: _apexGreen),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Descuento cliente frecuente (-5%): -Bs. 30',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: _apexGreen,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            // 5. Total estimado
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [_apexNavy, _apexNavyLight],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: _apexNavy.withValues(alpha: 0.22),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    'SUBTOTAL: Bs. 605 • DESC.: -Bs. 30',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.8,
                      color: Colors.white.withValues(alpha: 0.78),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Bs. 575.00',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.5,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Total estimado',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Colors.white.withValues(alpha: 0.75),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // 6. Botón de aprobación hacia SimuladorReparacion
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/simulador'),
              style: ElevatedButton.styleFrom(
                backgroundColor: _apexRed,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Aprobar e Iniciar Reparación',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                  SizedBox(width: 6),
                  Icon(Icons.chevron_right, size: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ItemPresupuestoVisual extends StatelessWidget {
  const _ItemPresupuestoVisual({required this.titulo, required this.monto});

  final String titulo;
  final String monto;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _grisBorde),
      ),
      child: Row(
        children: [
          const Icon(Icons.check_box, size: 20, color: _apexNavy),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              titulo,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: _apexNavy,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            monto,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: _apexNavy,
            ),
          ),
        ],
      ),
    );
  }
}
