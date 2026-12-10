import 'package:flutter/material.dart';

import '../models/cita.dart';
import '../models/orden_trabajo.dart';
import '../models/repuesto.dart';
import 'simulador_reparacion.dart';

const Color _apexNavy = Color(0xFF182230);
const Color _apexRed = Color(0xFFD9381E);
const Color _apexGreen = Color(0xFF15803D);
const Color _apexAmber = Color(0xFFEAB308);
const Color _apexBackground = Color(0xFFF7F8FA);
const Color _grisTexto = Color(0xFF6B7280);
const Color _grisBorde = Color(0xFFE5E7EB);

class InicioAvanzada extends StatefulWidget {
  const InicioAvanzada({super.key});

  @override
  State<InicioAvanzada> createState() => _InicioAvanzadaState();
}

class _InicioAvanzadaState extends State<InicioAvanzada> {
  Future<void> _abrirModulo(String ruta) async {
    await Navigator.pushNamed(context, ruta);
    if (!mounted) return;
    setState(() {});
  }

  Future<void> _abrirOrdenEnCurso(OrdenTrabajo? orden) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SimuladorReparacion(orden: orden),
      ),
    );
    if (!mounted) return;
    setState(() {});
  }

  int get _autosEnReparacion =>
      OrdenTrabajo.listaRAM.where((orden) => orden.etapa < 4).length;

  double get _ingresosDeHoy {
    if (SimuladorReparacion.ingresoAcumulado > 0) {
      return SimuladorReparacion.ingresoAcumulado;
    }
    return OrdenTrabajo.listaRAM
        .where((orden) => orden.etapa == 4)
        .fold(0.0, (suma, orden) => suma + orden.total);
  }

  OrdenTrabajo? get _ordenActiva {
    final pendientes = OrdenTrabajo.listaRAM.where((o) => o.etapa < 4);
    if (pendientes.isNotEmpty) return pendientes.last;
    if (OrdenTrabajo.listaRAM.isNotEmpty) return OrdenTrabajo.listaRAM.last;
    return null;
  }

  String _formatearBs(double monto) {
    final entero = monto.toStringAsFixed(0);
    final reg = RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))');
    final formateado = entero.replaceAllMapped(reg, (m) => '${m[1]}.');
    return 'Bs. $formateado';
  }

  @override
  Widget build(BuildContext context) {
    final ordenActual = _ordenActiva;

    return Scaffold(
      backgroundColor: _apexBackground,
      appBar: AppBar(
        backgroundColor: _apexNavy,
        foregroundColor: Colors.white,
        title: const Text('APEX AUTO CARE'),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final esPantallaAncha = constraints.maxWidth >= 700;

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 960),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'CONTROL DEL TALLER',
                                style: TextStyle(
                                  color: _apexRed,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.8,
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(
                                'Buenos días',
                                style: TextStyle(
                                  color: _apexNavy,
                                  fontSize: 25,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              SizedBox(height: 3),
                              Text(
                                'Miraflores • La Paz, Bolivia',
                                style: TextStyle(
                                  color: _grisTexto,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (esPantallaAncha)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: _apexGreen.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: _apexGreen.withValues(alpha: 0.3),
                              ),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.circle,
                                  size: 8,
                                  color: _apexGreen,
                                ),
                                SizedBox(width: 6),
                                Text(
                                  'Taller operativo',
                                  style: TextStyle(
                                    color: _apexGreen,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    GridView.count(
                      crossAxisCount: esPantallaAncha ? 4 : 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: esPantallaAncha ? 1.85 : 1.75,
                      children: [
                        _Indicador(
                          valor: '${Cita.listaRAM.length}',
                          etiqueta: 'Citas en agenda',
                          icono: Icons.calendar_month_outlined,
                          color: _apexNavy,
                        ),
                        _Indicador(
                          valor: '$_autosEnReparacion',
                          etiqueta: 'Autos en reparación',
                          icono: Icons.directions_car_outlined,
                          color: _apexGreen,
                        ),
                        _Indicador(
                          valor: '${Repuesto.totalAlertas}',
                          etiqueta: 'Alertas de stock',
                          icono: Icons.warning_amber_rounded,
                          color: _apexAmber,
                        ),
                        _Indicador(
                          valor: _formatearBs(_ingresosDeHoy),
                          etiqueta: 'Ingresos de hoy',
                          icono: Icons.payments_outlined,
                          color: _apexRed,
                          compacto: true,
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'MÓDULOS DEL TALLER',
                      style: TextStyle(
                        color: _grisTexto,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.4,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _Modulo(
                      numero: '01',
                      titulo: 'Agenda de Citas',
                      detalle: 'Revisa y organiza las próximas atenciones',
                      icono: Icons.calendar_month_outlined,
                      onTap: () => _abrirModulo('/citas'),
                      oscuro: true,
                    ),
                    _Modulo(
                      numero: '02',
                      titulo: 'Inventario de Repuestos',
                      detalle: 'Controla existencias y productos',
                      icono: Icons.inventory_2_outlined,
                      onTap: () => _abrirModulo('/repuestos'),
                    ),
                    _Modulo(
                      numero: '03',
                      titulo: 'Simulador de Reparación',
                      detalle: 'Sigue el avance del trabajo en curso',
                      icono: Icons.build_circle_outlined,
                      onTap: () => _abrirModulo('/simulador'),
                    ),
                    _Modulo(
                      numero: '04',
                      titulo: 'Reportes e Ingresos',
                      detalle: 'Consulta el movimiento del taller',
                      icono: Icons.bar_chart_rounded,
                      onTap: () => _abrirModulo('/reportes'),
                    ),
                    _Modulo(
                      numero: '05',
                      titulo: 'Catálogo, Clientes y Autos',
                      detalle: 'Herramientas de atención al cliente',
                      icono: Icons.people_alt_outlined,
                      onTap: () => _abrirModulo('/intermedia'),
                      acento: _apexGreen,
                    ),
                    const SizedBox(height: 8),
                    _tarjetaTrabajoActual(ordenActual),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        onDestinationSelected: (index) {
          const rutas = ['/', '/citas', '/repuestos', '/reportes'];
          if (index > 0) {
            _abrirModulo(rutas[index]);
          }
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            label: 'Citas',
          ),
          NavigationDestination(
            icon: Icon(Icons.inventory_2_outlined),
            label: 'Repuestos',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            label: 'Reportes',
          ),
        ],
      ),
    );
  }

  Widget _tarjetaTrabajoActual(OrdenTrabajo? orden) {
    final titulo = orden == null
        ? 'Sin órdenes activas'
        : '${orden.id} • Placa ${orden.placa}';
    final subtitulo = orden == null
        ? 'Toca para iniciar orden de demostración'
        : '${orden.servicioNombre} (Etapa ${orden.etapa}/4)';

    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => _abrirOrdenEnCurso(orden),
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: _grisBorde),
          ),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: _apexGreen.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: const Icon(
                  Icons.directions_car_outlined,
                  color: _apexGreen,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      orden != null && orden.etapa == 4
                          ? 'ÚLTIMA ORDEN FINALIZADA'
                          : 'EN TALLER',
                      style: const TextStyle(
                        color: _apexGreen,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      titulo,
                      style: const TextStyle(
                        color: _apexNavy,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitulo,
                      style: const TextStyle(color: _grisTexto, fontSize: 11),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: _grisTexto),
            ],
          ),
        ),
      ),
    );
  }
}

class _Indicador extends StatelessWidget {
  const _Indicador({
    required this.valor,
    required this.etiqueta,
    required this.icono,
    required this.color,
    this.compacto = false,
  });

  final String valor;
  final String etiqueta;
  final IconData icono;
  final Color color;
  final bool compacto;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _grisBorde),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    valor,
                    style: TextStyle(
                      color: _apexNavy,
                      fontSize: compacto ? 20 : 25,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icono, color: color, size: 17),
              ),
            ],
          ),
          Text(
            etiqueta,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: _grisTexto,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _Modulo extends StatelessWidget {
  const _Modulo({
    required this.numero,
    required this.titulo,
    required this.detalle,
    required this.icono,
    required this.onTap,
    this.oscuro = false,
    this.acento = _apexNavy,
  });

  final String numero;
  final String titulo;
  final String detalle;
  final IconData icono;
  final VoidCallback onTap;
  final bool oscuro;
  final Color acento;

  @override
  Widget build(BuildContext context) {
    final fondo = oscuro ? _apexNavy : Colors.white;
    final tituloColor = oscuro ? Colors.white : _apexNavy;
    final detalleColor = oscuro ? Colors.white70 : _grisTexto;

    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Material(
        color: fondo,
        borderRadius: BorderRadius.circular(13),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(13),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(13),
              border: Border.all(
                color: oscuro ? Colors.transparent : _grisBorde,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: oscuro
                        ? Colors.white.withValues(alpha: 0.12)
                        : acento.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    numero,
                    style: TextStyle(
                      color: oscuro ? Colors.white : acento,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Icon(icono, color: oscuro ? Colors.white : acento, size: 19),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        titulo,
                        style: TextStyle(
                          color: tituloColor,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        detalle,
                        style: TextStyle(color: detalleColor, fontSize: 10),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right, color: detalleColor, size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}