// PARTE DE: Cristhian — Maqueta UI de ReportesTaller (avance visual con datos en RAM).

import 'package:flutter/material.dart';

const Color _apexNavy = Color(0xFF182230);
const Color _apexNavyLight = Color(0xFF243449);
const Color _apexRed = Color(0xFFD9381E);
const Color _apexGreen = Color(0xFF15803D);
const Color _fondoSuave = Color(0xFFF7F8FA);
const Color _grisTexto = Color(0xFF6B7280);

class ReportesTaller extends StatelessWidget {
  const ReportesTaller({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _fondoSuave,
      appBar: AppBar(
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
                    'Inicio',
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
        title: const Text('Reportes e Ingresos'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. Tarjeta principal de ingresos totales en RAM
            Container(
              padding: const EdgeInsets.all(22),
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.analytics_outlined,
                        size: 15,
                        color: Colors.white.withValues(alpha: 0.75),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'INGRESOS DE EJEMPLO EN RAM',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.2,
                          color: Colors.white.withValues(alpha: 0.75),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Bs. 1,995.00',
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.5,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      '4 órdenes completadas  •  Ticket prom.: Bs. 499',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF4ADE80),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // 2. Desglose visual por tipo de servicio
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.bar_chart_rounded, size: 20, color: _apexNavy),
                      SizedBox(width: 8),
                      Text(
                        'Ingresos por tipo de servicio',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: _apexNavy,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 18),
                  _BarraServicio(
                    titulo: 'Mantenimiento preventivo',
                    porcentajeTexto: '48%',
                    monto: 'Bs. 960',
                    porcentaje: 0.48,
                    color: _apexNavy,
                  ),
                  SizedBox(height: 16),
                  _BarraServicio(
                    titulo: 'Frenos y suspensión',
                    porcentajeTexto: '34%',
                    monto: 'Bs. 685',
                    porcentaje: 0.34,
                    color: _apexRed,
                  ),
                  SizedBox(height: 16),
                  _BarraServicio(
                    titulo: 'Diagnóstico electrónico',
                    porcentajeTexto: '18%',
                    monto: 'Bs. 350',
                    porcentaje: 0.18,
                    color: _apexGreen,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // 3. Indicadores destacados con diseño en tarjetas
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Indicadores destacados',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: _apexNavy,
                    ),
                  ),
                  SizedBox(height: 12),
                  _TarjetaIndicador(
                    icono: Icons.emoji_events_outlined,
                    colorIcono: _apexRed,
                    etiqueta: 'Servicio líder',
                    valor: 'Cambio de aceite (3 veces)',
                  ),
                  SizedBox(height: 10),
                  _TarjetaIndicador(
                    icono: Icons.build_circle_outlined,
                    colorIcono: _apexGreen,
                    etiqueta: 'Repuesto más usado',
                    valor: 'Filtro 10W-40 (3 unid.)',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Pie de pantalla
            const Text(
              'Vista Previa Reportes (Avance Visual)',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: _grisTexto,
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

class _BarraServicio extends StatelessWidget {
  const _BarraServicio({
    required this.titulo,
    required this.porcentajeTexto,
    required this.monto,
    required this.porcentaje,
    required this.color,
  });

  final String titulo;
  final String porcentajeTexto;
  final String monto;
  final double porcentaje;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                titulo,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF374151),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                porcentajeTexto,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              monto,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w800,
                color: _apexNavy,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: porcentaje,
            minHeight: 9,
            backgroundColor: const Color(0xFFF1F5F9),
            valueColor: AlwaysStoppedAnimation(color),
          ),
        ),
      ],
    );
  }
}

class _TarjetaIndicador extends StatelessWidget {
  const _TarjetaIndicador({
    required this.icono,
    required this.colorIcono,
    required this.etiqueta,
    required this.valor,
  });

  final IconData icono;
  final Color colorIcono;
  final String etiqueta;
  final String valor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _fondoSuave,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: colorIcono.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icono, size: 20, color: colorIcono),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  etiqueta,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: _grisTexto,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  valor,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: _apexNavy,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}