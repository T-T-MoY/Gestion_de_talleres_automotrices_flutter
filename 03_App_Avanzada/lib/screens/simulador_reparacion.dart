import 'package:flutter/material.dart';

import '../models/cita.dart';
import '../models/cliente.dart';
import '../models/orden_trabajo.dart';
import '../models/vehiculo.dart';
import '../widgets/avisos.dart'; // <-- IMPORT NUEVO

const Color _apexNavy = Color(0xFF182230);
const Color _apexNavyLight = Color(0xFF243449);
const Color _apexRed = Color(0xFFD9381E);
const Color _apexGreen = Color(0xFF15803D);
const Color _apexBackground = Color(0xFFF7F8FA);
const Color _grisTexto = Color(0xFF6B7280);
const Color _grisBorde = Color(0xFFE5E7EB);

const List<String> _etapas = [
  'Recepción',
  'Diagnóstico',
  'Trabajo',
  'Control de calidad',
];

const List<IconData> _iconosEtapa = [
  Icons.assignment_turned_in_outlined,
  Icons.troubleshoot_rounded,
  Icons.build_circle_outlined,
  Icons.verified_outlined,
];

class SimuladorReparacion extends StatefulWidget {
  const SimuladorReparacion({super.key, this.orden});

  final OrdenTrabajo? orden;

  /// Arranca con el ingreso de la orden inicial ya finalizada (ORD-001).
  static double ingresoAcumulado = 346.0;

  @override
  State<SimuladorReparacion> createState() => _SimuladorReparacionState();
}

class _SimuladorReparacionState extends State<SimuladorReparacion> {
  late OrdenTrabajo _orden;

  /// Registra los IDs de las órdenes que ya fueron cobradas para evitar doble cobro.
  static final Set<String> _ordenesCobradas = {'ORD-001'};

  @override
  void initState() {
    super.initState();
    _orden = widget.orden ?? _obtenerOrdenInicial();
  }

  OrdenTrabajo _obtenerOrdenInicial() {
    if (OrdenTrabajo.listaRAM.isEmpty) {
      final nueva = OrdenTrabajo(
        id: 'ORD-NEW',
        placa: 'SIN-PLACA',
        etapa: 1,
        total: 0.0,
      );
      OrdenTrabajo.listaRAM.add(nueva);
      return nueva;
    }
    return OrdenTrabajo.listaRAM.last;
  }

  void _seleccionarOrden(OrdenTrabajo? nuevaOrden) {
    if (nuevaOrden == null) return;
    setState(() {
      _orden = nuevaOrden;
    });
  }

  bool get _ordenYaCobrada => _ordenesCobradas.contains(_orden.id);
  bool get _estaFinalizada => _orden.etapa == _etapas.length && _ordenYaCobrada;
  double get _progreso => _orden.etapa / _etapas.length;
  String get _nombreEtapa => '${_orden.etapa}. ${_etapas[_orden.etapa - 1]}';
  bool get _enEtapaFinal => _orden.etapa == _etapas.length;

  String get _infoVehiculoYCliente {
    final vehiculo = Vehiculo.listaRAM.where(
      (v) => v.placa.toUpperCase() == _orden.placa.toUpperCase(),
    );
    if (vehiculo.isEmpty) return 'Placa ${_orden.placa}';

    final v = vehiculo.first;
    final dueno = Cliente.listaRAM.where((c) => c.ci == v.ciDueno);
    final nombreDueno = dueno.isEmpty ? '' : ' • ${dueno.first.nombre}';
    return '${v.marca} ${v.modelo} (${v.placa})$nombreDueno';
  }

  void _avanzarEtapa() {
    if (_enEtapaFinal) {
      _finalizarReparacion();
      return;
    }
    setState(() {
      _orden.etapa++;
    });
  }

  void _finalizarReparacion() {
    if (_ordenYaCobrada) {
      mostrarAviso(context, 'Esta orden ya fue finalizada y sumada a caja.',
          tipo: TipoAviso.exito);
      return;
    }

    // NOTA: El stock ya se descontó al aprobar el presupuesto, por lo que no se resta aquí.

    // Actualizar la cita asociada a 'Completada'
    for (final cita in Cita.listaRAM) {
      if (cita.placa.toUpperCase() == _orden.placa.toUpperCase() &&
          cita.estado != 'Completada') {
        cita.estado = 'Completada';
        break;
      }
    }

    // Registrar ingreso y marcar orden
    setState(() {
      _ordenesCobradas.add(_orden.id);
      _orden.etapa = _etapas.length;
      SimuladorReparacion.ingresoAcumulado += _orden.total;
    });

    mostrarAviso(
      context,
      'Reparación finalizada: cita completada e ingreso sumado a caja.',
      tipo: TipoAviso.exito,
    );
  }

  @override
  Widget build(BuildContext context) {
    final porcentaje = (_progreso * 100).round();
    final citasPendientes = Cita.listaRAM
        .where((c) => c.estado == 'Confirmada' || c.estado == 'Pendiente')
        .toList();

    return Scaffold(
      backgroundColor: _apexBackground,
      appBar: AppBar(title: const Text('Simulador de Reparación')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (OrdenTrabajo.listaRAM.length > 1) ...[
              _selectorOrdenes(),
              const SizedBox(height: 12),
            ],
            _tarjetaOrden(),
            const SizedBox(height: 16),
            _tarjetaProgreso(porcentaje),
            const SizedBox(height: 16),
            _tarjetaEtapaActual(),
            const SizedBox(height: 16),
            _tarjetaTotal(),
            const SizedBox(height: 18),
            const Text(
              'ETAPAS DEL SERVICIO',
              style: TextStyle(
                color: _grisTexto,
                fontSize: 11,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 10),
            ...List.generate(_etapas.length, _tarjetaEtapa),
            const SizedBox(height: 10),
            SizedBox(
              height: 56,
              child: ElevatedButton.icon(
                onPressed: () {
                  if (_estaFinalizada) {
                    mostrarAviso(
                      context,
                      'Esta orden ya fue finalizada y sumada a caja.',
                      tipo: TipoAviso.exito,
                    );
                    return;
                  }
                  _avanzarEtapa();
                },
                icon: Icon(
                  _estaFinalizada
                      ? Icons.check_circle_outline
                      : _enEtapaFinal
                          ? Icons.flag_circle_outlined
                          : Icons.arrow_forward_rounded,
                ),
                label: Text(
                  _estaFinalizada
                      ? 'Orden Finalizada'
                      : _enEtapaFinal
                          ? 'Finalizar Reparación'
                          : 'Avanzar Etapa',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _estaFinalizada
                      ? Colors.grey.shade400
                      : _enEtapaFinal
                          ? _apexGreen
                          : _apexRed,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: () => Navigator.pushNamed(context, '/reportes'),
              icon: const Icon(Icons.bar_chart_rounded),
              label: const Text('Ver reporte de ingresos'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
            if (citasPendientes.isNotEmpty) ...[
              const SizedBox(height: 20),
              Text(
                'CITAS PENDIENTES POR COTIZAR (${citasPendientes.length})',
                style: const TextStyle(
                  color: _grisTexto,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              ...citasPendientes.map(
                (cita) => Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: _grisBorde),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.schedule, color: _apexNavy, size: 18),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${cita.hora} • ${cita.vehiculo} (${cita.placa})',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: _apexNavy,
                              ),
                            ),
                            Text(
                              '${cita.cliente} • ${cita.servicio}',
                              style: const TextStyle(
                                fontSize: 11,
                                color: _grisTexto,
                              ),
                            ),
                          ],
                        ),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pushNamed(
                          context,
                          '/presupuesto',
                          arguments: cita,
                        ),
                        child: const Text('Cotizar'),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ],
        ),
      ),
    );
  }

  Widget _selectorOrdenes() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _grisBorde),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<OrdenTrabajo>(
          value: _orden,
          isExpanded: true,
          items: OrdenTrabajo.listaRAM.map((orden) {
            final estado = _ordenesCobradas.contains(orden.id)
                ? 'Finalizada'
                : 'Etapa ${orden.etapa}/4';
            return DropdownMenuItem<OrdenTrabajo>(
              value: orden,
              child: Text(
                '${orden.id} • ${orden.placa} ($estado)',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: _apexNavy,
                ),
              ),
            );
          }).toList(),
          onChanged: _seleccionarOrden,
        ),
      ),
    );
  }

  Widget _tarjetaOrden() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: _grisBorde),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.directions_car_outlined,
                color: _apexNavy,
                size: 28,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Orden ${_orden.id}',
                      style: const TextStyle(
                        color: _apexNavy,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      _infoVehiculoYCliente,
                      style: const TextStyle(
                        color: _apexNavy,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      _orden.servicioNombre,
                      style: const TextStyle(color: _grisTexto, fontSize: 12),
                    ),
                  ],
                ),
              ),
              if (_estaFinalizada)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _apexGreen.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'Finalizada',
                    style: TextStyle(
                      color: _apexGreen,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final nombre in _orden.repuestosUsados)
                Chip(
                  label: Text(nombre),
                  avatar: const Icon(
                    Icons.settings_suggest_outlined,
                    size: 15,
                    color: _apexNavy,
                  ),
                  labelStyle: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: _apexNavy,
                  ),
                  backgroundColor: _apexBackground,
                  side: const BorderSide(color: _grisBorde),
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _tarjetaProgreso(int porcentaje) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: _grisBorde),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Progreso general',
                  style: TextStyle(
                    color: _apexNavy,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Text(
                '$porcentaje%',
                style: const TextStyle(
                  color: _apexGreen,
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: _progreso,
              minHeight: 9,
              backgroundColor: const Color(0xFFE8ECEF),
              valueColor: const AlwaysStoppedAnimation(_apexGreen),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Etapa ${_orden.etapa} de ${_etapas.length}',
            style: const TextStyle(color: _grisTexto, fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _tarjetaEtapaActual() {
    return Container(
      padding: const EdgeInsets.all(18),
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
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              _iconosEtapa[_orden.etapa - 1],
              color: Colors.white,
              size: 28,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ETAPA ACTUAL',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                    color: Colors.white.withValues(alpha: 0.70),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _nombreEtapa,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tarjetaTotal() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: _grisBorde),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: _apexGreen.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.receipt_long_outlined,
              color: _apexGreen,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Total acumulado de la orden',
                  style: TextStyle(
                    color: _grisTexto,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  _formatearBs(_orden.total),
                  style: const TextStyle(
                    color: _apexNavy,
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                'Ingreso taller',
                style: TextStyle(color: _grisTexto, fontSize: 11),
              ),
              const SizedBox(height: 2),
              Text(
                _formatearBs(SimuladorReparacion.ingresoAcumulado),
                style: const TextStyle(
                  color: _apexGreen,
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _tarjetaEtapa(int indice) {
    final etapa = indice + 1;
    final completada = etapa < _orden.etapa || _estaFinalizada;
    final activa = etapa == _orden.etapa && !_estaFinalizada;
    final color = completada
        ? _apexGreen
        : activa
            ? _apexRed
            : _grisTexto;
    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 13),
      decoration: BoxDecoration(
        color: completada ? const Color(0xFFF0FDF4) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: activa ? _apexRed : _grisBorde,
          width: activa ? 1.4 : 1,
        ),
      ),
      child: Row(
        children: [
          Icon(
            completada
                ? Icons.check_circle
                : activa
                    ? Icons.build_circle_outlined
                    : Icons.radio_button_unchecked,
            color: color,
            size: 19,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              '$etapa. ${_etapas[indice]}',
              style: TextStyle(
                color: color,
                fontSize: 13,
                fontWeight: activa || completada
                    ? FontWeight.w700
                    : FontWeight.w500,
              ),
            ),
          ),
          if (activa)
            const Text(
              'En curso',
              style: TextStyle(
                color: _apexRed,
                fontSize: 10,
                fontWeight: FontWeight.w800,
              ),
            ),
        ],
      ),
    );
  }

  String _formatearBs(double monto) => 'Bs. ${monto.toStringAsFixed(2)}';
}