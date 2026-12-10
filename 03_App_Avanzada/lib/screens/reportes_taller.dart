import 'package:flutter/material.dart';

import '../models/cita.dart';
import '../models/cliente.dart';
import '../models/orden_trabajo.dart';
import '../models/vehiculo.dart';

const Color _apexNavy = Color(0xFF182230);
const Color _apexNavyLight = Color(0xFF243449);
const Color _apexRed = Color(0xFFD9381E);
const Color _apexGreen = Color(0xFF15803D);
const Color _fondoSuave = Color(0xFFF7F8FA);
const Color _grisTexto = Color(0xFF6B7280);
const Color _grisBorde = Color(0xFFE5E7EB);

class ReportesTaller extends StatelessWidget {
  const ReportesTaller({super.key});

  String _datosClienteYAuto(String placa) {
    final vehiculos = Vehiculo.listaRAM.where(
      (v) => v.placa.toUpperCase() == placa.toUpperCase(),
    );
    if (vehiculos.isEmpty) return 'Placa $placa';

    final v = vehiculos.first;
    final clientes = Cliente.listaRAM.where((c) => c.ci == v.ciDueno);
    final nombreCliente =
        clientes.isEmpty ? 'Cliente no registrado' : clientes.first.nombre;

    return '${v.marca} ${v.modelo} (${v.placa}) • $nombreCliente';
  }

  @override
  Widget build(BuildContext context) {
    final ordenesCompletadas =
        OrdenTrabajo.listaRAM.where((o) => o.etapa == 4).toList();
    final ordenesEnCurso =
        OrdenTrabajo.listaRAM.where((o) => o.etapa < 4).toList();

    final double ingresosTotales = ordenesCompletadas.fold(
      0.0,
      (sum, orden) => sum + orden.total,
    );
    final double ticketPromedio = ordenesCompletadas.isNotEmpty
        ? ingresosTotales / ordenesCompletadas.length
        : 0.0;

    final int citasCompletadas = Cita.listaRAM
        .where((c) => c.estado.toLowerCase() == 'completada')
        .length;
    final int citasPendientes = Cita.listaRAM
        .where((c) => c.estado.toLowerCase() != 'completada')
        .length;

    final Map<String, double> ingresosPorServicio = {};
    final Map<String, int> conteoServicios = {};
    final Map<String, int> conteoRepuestos = {};

    for (final orden in ordenesCompletadas) {
      ingresosPorServicio[orden.servicioNombre] =
          (ingresosPorServicio[orden.servicioNombre] ?? 0) + orden.total;
      conteoServicios[orden.servicioNombre] =
          (conteoServicios[orden.servicioNombre] ?? 0) + 1;
      for (final rep in orden.repuestosUsados) {
        conteoRepuestos[rep] = (conteoRepuestos[rep] ?? 0) + 1;
      }
    }

    String servicioLider = 'Sin datos aún';
    int maxServicio = 0;
    conteoServicios.forEach((key, value) {
      if (value > maxServicio) {
        maxServicio = value;
        servicioLider = key;
      }
    });

    String repuestoTop = 'Sin repuestos usados';
    int maxRepuesto = 0;
    conteoRepuestos.forEach((key, value) {
      if (value > maxRepuesto) {
        maxRepuesto = value;
        repuestoTop = key;
      }
    });

    final colores = [
      _apexNavy,
      _apexRed,
      _apexGreen,
      Colors.orange,
      Colors.purple,
    ];
    int colorIndex = 0;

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
            // 1. Tarjeta principal de caja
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
                        'INGRESOS COBRADOS EN TALLER',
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
                  Text(
                    'Bs. ${ingresosTotales.toStringAsFixed(2)}',
                    style: const TextStyle(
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
                    child: Text(
                      '${ordenesCompletadas.length} completadas  •  Ticket prom.: Bs. ${ticketPromedio.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF4ADE80),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // 2. Resumen operativo de citas y órdenes
            Row(
              children: [
                Expanded(
                  child: _MiniResumen(
                    valor: '$citasCompletadas / ${Cita.listaRAM.length}',
                    etiqueta: 'Citas atendidas',
                    color: _apexGreen,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _MiniResumen(
                    valor: '$citasPendientes',
                    etiqueta: 'Citas por atender',
                    color: _apexNavy,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _MiniResumen(
                    valor: '${ordenesEnCurso.length}',
                    etiqueta: 'En reparación',
                    color: _apexRed,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // 3. Desglose por tipo de servicio
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: _grisBorde),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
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
                  const SizedBox(height: 18),
                  if (ingresosPorServicio.isEmpty)
                    const Text(
                      'Aún no hay reparaciones finalizadas. Completa una orden en el Simulador para ver el desglose.',
                      style: TextStyle(color: _grisTexto, fontSize: 13),
                    )
                  else
                    ...ingresosPorServicio.entries.map((entry) {
                      final porcentaje = ingresosTotales > 0
                          ? (entry.value / ingresosTotales)
                          : 0.0;
                      final color = colores[colorIndex % colores.length];
                      colorIndex++;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: _BarraServicio(
                          titulo: entry.key,
                          porcentajeTexto:
                              '${(porcentaje * 100).toStringAsFixed(0)}%',
                          monto: 'Bs. ${entry.value.toStringAsFixed(0)}',
                          porcentaje: porcentaje,
                          color: color,
                        ),
                      );
                    }),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 4. Indicadores destacados
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: _grisBorde),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Indicadores destacados',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: _apexNavy,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _TarjetaIndicador(
                    icono: Icons.emoji_events_outlined,
                    colorIcono: _apexRed,
                    etiqueta: 'Servicio más solicitado',
                    valor: maxServicio > 0
                        ? '$servicioLider ($maxServicio ${maxServicio == 1 ? 'vez' : 'veces'})'
                        : servicioLider,
                  ),
                  const SizedBox(height: 10),
                  _TarjetaIndicador(
                    icono: Icons.build_circle_outlined,
                    colorIcono: _apexGreen,
                    etiqueta: 'Repuesto más utilizado',
                    valor: maxRepuesto > 0
                        ? '$repuestoTop ($maxRepuesto unid.)'
                        : repuestoTop,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 5. Detalle de trabajos realizados (auditoría real)
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: _grisBorde),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.receipt_long_outlined,
                        size: 20,
                        color: _apexNavy,
                      ),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          'Detalle de órdenes cobradas',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: _apexNavy,
                          ),
                        ),
                      ),
                      Text(
                        '${ordenesCompletadas.length}',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: _grisTexto,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  if (ordenesCompletadas.isEmpty)
                    const Text(
                      'Ninguna orden ha llegado a etapa 4 todavía.',
                      style: TextStyle(color: _grisTexto, fontSize: 13),
                    )
                  else
                    ...ordenesCompletadas.map((orden) {
                      final repuestosTexto = orden.repuestosUsados.isEmpty
                          ? 'Sin repuestos adicionales'
                          : 'Repuestos: ${orden.repuestosUsados.join(', ')}';
                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: _fondoSuave,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: _grisBorde),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: _apexNavy.withValues(alpha: 0.08),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    orden.id,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w800,
                                      color: _apexNavy,
                                    ),
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  'Bs. ${orden.total.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w800,
                                    color: _apexGreen,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              orden.servicioNombre,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: _apexNavy,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              _datosClienteYAuto(orden.placa),
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF374151),
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              repuestosTexto,
                              style: const TextStyle(
                                fontSize: 11,
                                color: _grisTexto,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _MiniResumen extends StatelessWidget {
  const _MiniResumen({
    required this.valor,
    required this.etiqueta,
    required this.color,
  });

  final String valor;
  final String etiqueta;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _grisBorde),
      ),
      child: Column(
        children: [
          Text(
            valor,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            etiqueta,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: _grisTexto,
            ),
          ),
        ],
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
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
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
        border: Border.all(color: _grisBorde),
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