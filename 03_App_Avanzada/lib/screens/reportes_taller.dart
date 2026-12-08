import 'dart:math'; // <-- IMPORTANTE: Para generar datos aleatorios
import 'package:flutter/material.dart';
import '../models/orden_trabajo.dart';

const Color _apexNavy = Color(0xFF182230);
const Color _apexNavyLight = Color(0xFF243449);
const Color _apexRed = Color(0xFFD9381E);
const Color _apexGreen = Color(0xFF15803D);
const Color _fondoSuave = Color(0xFFF7F8FA);
const Color _grisTexto = Color(0xFF6B7280);

class ReportesTaller extends StatefulWidget {
  const ReportesTaller({super.key});

  @override
  State<ReportesTaller> createState() => _ReportesTallerState();
}

class _ReportesTallerState extends State<ReportesTaller> {
  @override
  void initState() {
    super.initState();
    _cargarDatosDePruebaSiEsNecesario();
  }

  void _cargarDatosDePruebaSiEsNecesario() {
    if (OrdenTrabajo.listaRAM.isEmpty) {
      OrdenTrabajo.listaRAM.addAll([
        OrdenTrabajo(id: '1', placa: '123ABC', etapa: 4, total: 500, servicioNombre: 'Mantenimiento preventivo', repuestosUsados: ['Filtro 10W-40']),
        OrdenTrabajo(id: '2', placa: '456DEF', etapa: 4, total: 685, servicioNombre: 'Frenos y suspensión', repuestosUsados: ['Pastillas de freno', 'Filtro 10W-40']),
        OrdenTrabajo(id: '3', placa: '789GHI', etapa: 4, total: 460, servicioNombre: 'Mantenimiento preventivo', repuestosUsados: ['Filtro 10W-40']),
        OrdenTrabajo(id: '4', placa: '012JKL', etapa: 4, total: 350, servicioNombre: 'Diagnóstico electrónico', repuestosUsados: []),
      ]);
    }
  }

  // --- NUEVA FUNCIÓN: Para simular una orden en vivo ---
  void _simularNuevaOrden() {
    final random = Random();
    final servicios = ['Mantenimiento preventivo', 'Frenos y suspensión', 'Diagnóstico electrónico', 'Cambio de aceite'];
    final repuestos = ['Filtro 10W-40', 'Pastillas de freno', 'Bujías', 'Aceite 20W-50'];

    // Generamos una orden aleatoria
    final nuevoServicio = servicios[random.nextInt(servicios.length)];
    final nuevoRepuesto = repuestos[random.nextInt(repuestos.length)];
    final nuevoTotal = (random.nextInt(10) + 1) * 100.0; // Entre 100 y 1000 Bs

    setState(() {
      OrdenTrabajo.listaRAM.add(
        OrdenTrabajo(
          id: '${DateTime.now().millisecondsSinceEpoch}', // ID único
          placa: 'NUEVA-${random.nextInt(999)}',
          etapa: 4,
          total: nuevoTotal,
          servicioNombre: nuevoServicio,
          repuestosUsados: [nuevoRepuesto],
        ),
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Orden simulada: $nuevoServicio por Bs. $nuevoTotal'),
        backgroundColor: _apexGreen,
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ordenes = OrdenTrabajo.listaRAM;
    
    // 1. Cálculos dinámicos
    final double ingresosTotales = ordenes.fold(0.0, (sum, orden) => sum + orden.total);
    final double ticketPromedio = ordenes.isNotEmpty ? ingresosTotales / ordenes.length : 0.0;

    final Map<String, double> ingresosPorServicio = {};
    final Map<String, int> conteoServicios = {};
    final Map<String, int> conteoRepuestos = {};

    for (var orden in ordenes) {
      ingresosPorServicio[orden.servicioNombre] = (ingresosPorServicio[orden.servicioNombre] ?? 0) + orden.total;
      conteoServicios[orden.servicioNombre] = (conteoServicios[orden.servicioNombre] ?? 0) + 1;
      for (var rep in orden.repuestosUsados) {
        conteoRepuestos[rep] = (conteoRepuestos[rep] ?? 0) + 1;
      }
    }

    String servicioLider = 'Ninguno';
    int maxServicio = 0;
    conteoServicios.forEach((key, value) {
      if (value > maxServicio) { maxServicio = value; servicioLider = key; }
    });

    String repuestoTop = 'Ninguno';
    int maxRepuesto = 0;
    conteoRepuestos.forEach((key, value) {
      if (value > maxRepuesto) { maxRepuesto = value; repuestoTop = key; }
    });

    final colores = [_apexNavy, _apexRed, _apexGreen, Colors.orange, Colors.purple];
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
              decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.14), borderRadius: BorderRadius.circular(10)),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.arrow_back_ios_new, size: 12, color: Colors.white),
                  SizedBox(width: 4),
                  Text('Inicio', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ),
        ),
        title: const Text('Reportes e Ingresos'),
      ),
      // --- BOTÓN FLOTANTE PARA SIMULAR EN VIVO ---
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _simularNuevaOrden,
        backgroundColor: _apexGreen,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_task),
        label: const Text('Simular Orden'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Tarjeta principal
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [_apexNavy, _apexNavyLight], begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [BoxShadow(color: _apexNavy.withValues(alpha: 0.22), blurRadius: 12, offset: const Offset(0, 6))],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.analytics_outlined, size: 15, color: Colors.white.withValues(alpha: 0.75)),
                      const SizedBox(width: 6),
                      Text('INGRESOS DEL TALLER', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.2, color: Colors.white.withValues(alpha: 0.75))),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text('Bs. ${ingresosTotales.toStringAsFixed(2)}', style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w900, letterSpacing: -0.5, color: Colors.white)),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.10), borderRadius: BorderRadius.circular(20)),
                    child: Text('${ordenes.length} órdenes completadas  •  Ticket prom.: Bs. ${ticketPromedio.toStringAsFixed(0)}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF4ADE80))),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            
            // Barras
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFE5E7EB))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.bar_chart_rounded, size: 20, color: _apexNavy),
                      SizedBox(width: 8),
                      Text('Ingresos por tipo de servicio', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: _apexNavy)),
                    ],
                  ),
                  const SizedBox(height: 18),
                  if (ingresosPorServicio.isEmpty)
                    const Text('No hay datos disponibles', style: TextStyle(color: _grisTexto))
                  else
                    ...ingresosPorServicio.entries.map((entry) {
                      final porcentaje = ingresosTotales > 0 ? (entry.value / ingresosTotales) : 0.0;
                      final color = colores[colorIndex % colores.length];
                      colorIndex++;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: _BarraServicio(
                          titulo: entry.key,
                          porcentajeTexto: '${(porcentaje * 100).toStringAsFixed(0)}%',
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
            
            // Indicadores
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFE5E7EB))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Indicadores destacados', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: _apexNavy)),
                  const SizedBox(height: 12),
                  _TarjetaIndicador(icono: Icons.emoji_events_outlined, colorIcono: _apexRed, etiqueta: 'Servicio líder', valor: '$servicioLider ($maxServicio veces)'),
                  const SizedBox(height: 10),
                  _TarjetaIndicador(icono: Icons.build_circle_outlined, colorIcono: _apexGreen, etiqueta: 'Repuesto más usado', valor: '$repuestoTop ($maxRepuesto unid.)'),
                ],
              ),
            ),
            const SizedBox(height: 60), // Espacio extra para que el botón no tape nada
          ],
        ),
      ),
    );
  }
}

// (Los widgets _BarraServicio y _TarjetaIndicador se mantienen exactamente igual que antes)
class _BarraServicio extends StatelessWidget {
  const _BarraServicio({required this.titulo, required this.porcentajeTexto, required this.monto, required this.porcentaje, required this.color});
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
            Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
            const SizedBox(width: 8),
            Expanded(child: Text(titulo, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF374151)))),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(color: color.withValues(alpha: 0.10), borderRadius: BorderRadius.circular(6)),
              child: Text(porcentajeTexto, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: color)),
            ),
            const SizedBox(width: 8),
            Text(monto, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: _apexNavy)),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(value: porcentaje, minHeight: 9, backgroundColor: const Color(0xFFF1F5F9), valueColor: AlwaysStoppedAnimation(color)),
        ),
      ],
    );
  }
}

class _TarjetaIndicador extends StatelessWidget {
  const _TarjetaIndicador({required this.icono, required this.colorIcono, required this.etiqueta, required this.valor});
  final IconData icono;
  final Color colorIcono;
  final String etiqueta;
  final String valor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: _fondoSuave, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: colorIcono.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(10)),
            child: Icon(icono, size: 20, color: colorIcono),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(etiqueta, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: _grisTexto)),
                const SizedBox(height: 2),
                Text(valor, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: _apexNavy)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}