import 'package:flutter/material.dart';

import '../models/orden_trabajo.dart';
import '../models/repuesto.dart';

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
  const SimuladorReparacion({super.key});

  /// Ingreso acumulado del taller. Se conserva entre visitas a la pantalla.
  static double ingresoAcumulado = 0;

  @override
  State<SimuladorReparacion> createState() => _SimuladorReparacionState();
}

class _SimuladorReparacionState extends State<SimuladorReparacion> {
  static const String _idOrdenEjemplo = 'ORD-001';

  int _etapaActual = 1;
  bool _ingresoRegistrado = false;
  late OrdenTrabajo _orden;

  @override
  void initState() {
    super.initState();
    _orden = _obtenerOCrearOrdenEjemplo();
  }

  /// Crea la orden de ejemplo una sola vez en [OrdenTrabajo.listaRAM].
  OrdenTrabajo _obtenerOCrearOrdenEjemplo() {
    for (final orden in OrdenTrabajo.listaRAM) {
      if (orden.id == _idOrdenEjemplo) {
        return orden;
      }
    }

    final nueva = OrdenTrabajo(
      id: _idOrdenEjemplo,
      placa: '1234ABC',
      etapa: 1,
      total: 500.0,
      repuestosUsados: ['Aceite', 'Filtro'],
    );
    OrdenTrabajo.listaRAM.add(nueva);
    return nueva;
  }

  double get _progreso => _etapaActual / _etapas.length;

  String get _nombreEtapa => '$_etapaActual. ${_etapas[_etapaActual - 1]}';

  bool get _enEtapaFinal => _etapaActual == _etapas.length;

  void _avanzarEtapa() {
    if (_enEtapaFinal) {
      _finalizarReparacion();
      return;
    }

    setState(() {
      _etapaActual++;
      _orden.etapa = _etapaActual;
    });
  }

  void _finalizarReparacion() {
    // Evita sumar el ingreso (y descontar stock) más de una vez.
    if (_ingresoRegistrado) {
      _mostrarSnackBar('El ingreso de esta orden ya fue registrado.');
      return;
    }

    for (final nombre in _orden.repuestosUsados) {
      final repuesto = _buscarRepuesto(nombre);
      if (repuesto == null) {
        continue;
      }
      if (repuesto.stock > 0) {
        repuesto.stock--;
      }
    }

    setState(() {
      _ingresoRegistrado = true;
      _orden.etapa = _etapas.length;
      SimuladorReparacion.ingresoAcumulado += _orden.total;
    });

    _mostrarSnackBar(
      'Reparación finalizada. Stock actualizado e ingreso registrado',
    );
  }

  /// Busca por nombre exacto y, si no hay coincidencia, por coincidencia parcial.
  Repuesto? _buscarRepuesto(String nombre) {
    final buscado = nombre.trim().toLowerCase();

    for (final repuesto in Repuesto.listaRAM) {
      if (repuesto.nombre.toLowerCase() == buscado) {
        return repuesto;
      }
    }

    for (final repuesto in Repuesto.listaRAM) {
      if (repuesto.nombre.toLowerCase().contains(buscado)) {
        return repuesto;
      }
    }

    return null;
  }

  void _mostrarSnackBar(String mensaje) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(mensaje),
          backgroundColor: _apexNavy,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final porcentaje = (_progreso * 100).round();

    return Scaffold(
      backgroundColor: _apexBackground,
      appBar: AppBar(title: const Text('Simulador de Reparación')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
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
                onPressed: _avanzarEtapa,
                icon: Icon(
                  _enEtapaFinal
                      ? Icons.flag_circle_outlined
                      : Icons.arrow_forward_rounded,
                ),
                label: Text(
                  _enEtapaFinal ? 'Finalizar Reparación' : 'Avanzar Etapa',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _enEtapaFinal ? _apexGreen : _apexRed,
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
            const SizedBox(height: 8),
          ],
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
                      'Placa ${_orden.placa} • Etapa ${_orden.etapa} de ${_etapas.length}',
                      style: const TextStyle(
                        color: _grisTexto,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              if (_ingresoRegistrado)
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
            'Etapa $_etapaActual de ${_etapas.length}',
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
              _iconosEtapa[_etapaActual - 1],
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
    final completada = etapa < _etapaActual || _ingresoRegistrado;
    final activa = etapa == _etapaActual && !_ingresoRegistrado;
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
