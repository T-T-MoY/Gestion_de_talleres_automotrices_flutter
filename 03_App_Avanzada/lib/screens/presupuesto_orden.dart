import 'package:flutter/material.dart';

import '../models/cita.dart';
import '../models/orden_trabajo.dart';
import '../models/repuesto.dart';
import '../models/servicio.dart';
import '../widgets/avisos.dart'; // <-- IMPORT NUEVO
import 'simulador_reparacion.dart';

const Color _apexNavy = Color(0xFF182230);
const Color _apexNavyLight = Color(0xFF243449);
const Color _apexRed = Color(0xFFD9381E);
const Color _apexGreen = Color(0xFF15803D);
const Color _fondoSuave = Color(0xFFF7F8FA);
const Color _grisTexto = Color(0xFF6B7280);
const Color _grisBorde = Color(0xFFE5E7EB);

class PresupuestoOrden extends StatefulWidget {
  const PresupuestoOrden({super.key, this.cita});

  final Cita? cita;

  @override
  State<PresupuestoOrden> createState() => _PresupuestoOrdenState();
}

class _PresupuestoOrdenState extends State<PresupuestoOrden> {
  final Set<Servicio> _serviciosSeleccionados = {};
  final Map<Repuesto, int> _repuestosSeleccionados = {};
  bool _descuentoFrecuente = true;
  bool _comboSeleccionado = false;
  bool _ordenAprobada = false;

  @override
  void initState() {
    super.initState();
    final servicios = Servicio.listaRAM;
    if (widget.cita == null) {
      if (servicios.isNotEmpty) {
        _serviciosSeleccionados.add(servicios.first);
        _sugerirRepuestosDeServicio(servicios.first);
      }
    } else {
      final servicio = _servicioDeCita(widget.cita!, servicios);
      if (servicio != null) {
        _serviciosSeleccionados.add(servicio);
        _sugerirRepuestosDeServicio(servicio);
      }
    }
  }

  void _sugerirRepuestosDeServicio(Servicio servicio) {
    for (final repuesto in Repuesto.listaRAM) {
      if (repuesto.stock > 0 &&
          repuesto.serviciosAsociados.contains(servicio.nombre)) {
        _repuestosSeleccionados[repuesto] = 1;
      }
    }
  }

  void _quitarRepuestosDeServicio(Servicio servicio) {
    final nombresStillNeeded = _serviciosSeleccionados
        .expand((s) => Repuesto.listaRAM
            .where((r) => r.serviciosAsociados.contains(s.nombre))
            .map((r) => r.nombre))
        .toSet();

    _repuestosSeleccionados.removeWhere(
      (repuesto, _) =>
          repuesto.serviciosAsociados.contains(servicio.nombre) &&
          !nombresStillNeeded.contains(repuesto.nombre),
    );
  }

  Servicio? _servicioDeCita(Cita cita, List<Servicio> servicios) {
    final texto = cita.servicio.toLowerCase();
    for (final servicio in servicios) {
      if (servicio.nombre.toLowerCase() == texto) return servicio;
    }
    for (final servicio in servicios) {
      if (servicio.nombre.toLowerCase().contains(texto) ||
          texto.contains(servicio.nombre.toLowerCase())) {
        return servicio;
      }
    }
    return servicios.isEmpty ? null : servicios.first;
  }

  double get _subtotalServicios => _serviciosSeleccionados.fold<double>(
        0,
        (total, servicio) => total + servicio.tarifa,
      );

  double get _subtotalRepuestos => _repuestosSeleccionados.entries.fold<double>(
        0,
        (total, entry) => total + entry.key.precio * entry.value,
      );

  double get _subtotal => _subtotalServicios + _subtotalRepuestos;

  bool get _comboDisponible =>
      _serviciosSeleccionados.isNotEmpty && _repuestosSeleccionados.isNotEmpty;

  double get _descuentoCombo => _comboSeleccionado && _comboDisponible
      ? (_subtotal * 0.10).roundToDouble()
      : 0;

  double get _descuentoCliente => _descuentoFrecuente
      ? ((_subtotal - _descuentoCombo) * 0.05).roundToDouble()
      : 0;

  double get _total => _subtotal - _descuentoCombo - _descuentoCliente;

  @override
  Widget build(BuildContext context) {
    final cita = widget.cita;
    return Scaffold(
      backgroundColor: _fondoSuave,
      appBar: AppBar(
        backgroundColor: _apexNavy,
        foregroundColor: Colors.white,
        surfaceTintColor: _apexNavy,
        elevation: 0,
        centerTitle: true,
        leadingWidth: 100,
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
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _tarjetaCita(cita),
          const SizedBox(height: 16),
          _encabezado('Mano de obra y servicios del catálogo'),
          const SizedBox(height: 8),
          ...Servicio.listaRAM.map(_filaServicio),
          const SizedBox(height: 14),
          _encabezado('Repuestos requeridos (se descuentan al aprobar)'),
          const SizedBox(height: 8),
          ...Repuesto.listaRAM.map(_filaRepuesto),
          const SizedBox(height: 10),
          _opcionDescuento(
            titulo: 'Combo servicio + repuestos (-10%)',
            subtitulo: _comboDisponible
                ? 'Descuento del 10% sobre el subtotal.'
                : 'Selecciona al menos un servicio y un repuesto.',
            valor: _comboSeleccionado,
            habilitado: _comboDisponible,
            alCambiar: (valor) => setState(() => _comboSeleccionado = valor),
            color: _apexNavy,
          ),
          const SizedBox(height: 8),
          _opcionDescuento(
            titulo: 'Cliente frecuente (-5%)',
            subtitulo: 'Se calcula después del descuento de combo.',
            valor: _descuentoFrecuente,
            habilitado: true,
            alCambiar: (valor) => setState(() => _descuentoFrecuente = valor),
            color: _apexGreen,
          ),
          const SizedBox(height: 16),
          _tarjetaTotal(),
          const SizedBox(height: 16),
          SizedBox(
            height: 54,
            child: ElevatedButton(
              onPressed: _serviciosSeleccionados.isEmpty || _ordenAprobada
                  ? null
                  : _aprobarOrden,
              style: ElevatedButton.styleFrom(
                backgroundColor: _apexRed,
                foregroundColor: Colors.white,
                disabledBackgroundColor: Colors.grey.shade300,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _ordenAprobada
                        ? 'Orden creada'
                        : 'Aprobar e Iniciar Reparación',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Icon(Icons.chevron_right, size: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tarjetaCita(Cita? cita) {
    return Container(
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
            cita == null ? 'PRESUPUESTO MANUAL' : 'CITA • ${cita.cliente}',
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
                ? 'Selecciona servicios y repuestos'
                : '${cita.vehiculo} (${cita.placa})',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: _apexNavy,
            ),
          ),
          if (cita != null) ...[
            const SizedBox(height: 3),
            Text(
              '${cita.servicio} • ${_fechaHora(cita)}',
              style: const TextStyle(fontSize: 12, color: _grisTexto),
            ),
          ],
        ],
      ),
    );
  }

  Widget _encabezado(String titulo) => Text(
        '$titulo:',
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: _grisTexto,
        ),
      );

  Widget _filaServicio(Servicio servicio) {
    final seleccionado = _serviciosSeleccionados.contains(servicio);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: seleccionado ? _apexNavy : _grisBorde,
            width: seleccionado ? 1.4 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: CheckboxListTile(
          value: seleccionado,
          onChanged: (valor) {
            setState(() {
              if (valor == true) {
                _serviciosSeleccionados.add(servicio);
                _sugerirRepuestosDeServicio(servicio);
              } else {
                _serviciosSeleccionados.remove(servicio);
                _quitarRepuestosDeServicio(servicio);
                if (_serviciosSeleccionados.isEmpty) _comboSeleccionado = false;
              }
            });
          },
          activeColor: _apexNavy,
          dense: true,
          controlAffinity: ListTileControlAffinity.leading,
          title: Text(
            servicio.nombre,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: _apexNavy,
            ),
          ),
          subtitle: Text(
            '${servicio.categoria} • ${servicio.minutos} min',
            style: const TextStyle(fontSize: 11, color: _grisTexto),
          ),
          secondary: Text(
            _moneda(servicio.tarifa),
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: _apexNavy,
            ),
          ),
        ),
      ),
    );
  }

  Widget _filaRepuesto(Repuesto repuesto) {
    final cantidad = _repuestosSeleccionados[repuesto] ?? 0;
    final sinStock = repuesto.agotado;

    return InkWell(
      onTap: sinStock
          ? () => mostrarAviso(
                context,
                '${repuesto.nombre} está agotado. Repón stock en Inventario.',
                tipo: TipoAviso.alerta,
              )
          : null,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: sinStock ? const Color(0xFFF3F4F6) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: sinStock
                ? const Color(0xFFFCA5A5)
                : cantidad > 0
                    ? _apexNavy
                    : _grisBorde,
            width: cantidad > 0 ? 1.4 : 1,
          ),
        ),
        child: Row(
          children: [
            Checkbox(
              value: cantidad > 0,
              onChanged: sinStock
                  ? null
                  : (marcado) => setState(() {
                        if (marcado == true) {
                          _repuestosSeleccionados[repuesto] = 1;
                        } else {
                          _repuestosSeleccionados.remove(repuesto);
                          if (_repuestosSeleccionados.isEmpty) {
                            _comboSeleccionado = false;
                          }
                        }
                      }),
              activeColor: _apexNavy,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          repuesto.nombre,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: sinStock ? _grisTexto : _apexNavy,
                            decoration:
                                sinStock ? TextDecoration.lineThrough : null,
                          ),
                        ),
                      ),
                      if (sinStock) ...[
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFEE2E2),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text(
                            'AGOTADO',
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                              color: _apexRed,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    sinStock
                        ? 'Sin existencias en inventario'
                        : '${_moneda(repuesto.precio)} • Stock disponible: ${repuesto.stock}',
                    style: TextStyle(
                      fontSize: 11,
                      color: sinStock ? _apexRed : _grisTexto,
                      fontWeight: sinStock ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
            if (sinStock)
              const Padding(
                padding: EdgeInsets.only(right: 8),
                child: Icon(Icons.block, size: 18, color: _apexRed),
              )
            else if (cantidad > 0) ...[
              IconButton(
                tooltip: 'Quitar una unidad',
                onPressed: () => setState(() {
                  if (cantidad == 1) {
                    _repuestosSeleccionados.remove(repuesto);
                    if (_repuestosSeleccionados.isEmpty) {
                      _comboSeleccionado = false;
                    }
                  } else {
                    _repuestosSeleccionados[repuesto] = cantidad - 1;
                  }
                }),
                icon: const Icon(Icons.remove_circle_outline, size: 20),
                visualDensity: VisualDensity.compact,
              ),
              Text(
                '$cantidad',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              IconButton(
                tooltip: 'Agregar una unidad',
                onPressed: () {
                  if (cantidad < repuesto.stock) {
                    setState(
                        () => _repuestosSeleccionados[repuesto] = cantidad + 1);
                  } else {
                    mostrarAviso(
                      context,
                      'Stock máximo alcanzado: solo quedan ${repuesto.stock} unid. de ${repuesto.nombre}.',
                      tipo: TipoAviso.alerta,
                    );
                  }
                },
                icon: Icon(
                  Icons.add_circle_outline,
                  size: 20,
                  color: cantidad < repuesto.stock
                      ? _apexNavy
                      : Colors.grey.shade400,
                ),
                visualDensity: VisualDensity.compact,
              ),
            ] else
              Text(
                _moneda(repuesto.precio),
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: _apexNavy,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _opcionDescuento({
    required String titulo,
    required String subtitulo,
    required bool valor,
    required bool habilitado,
    required ValueChanged alCambiar,
    required Color color,
  }) {
    return GestureDetector(
      onTap: !habilitado
          ? () => mostrarAviso(
                context,
                'El combo requiere al menos 1 servicio y 1 repuesto seleccionado.',
                tipo: TipoAviso.info,
              )
          : null,
      child: Material(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: _grisBorde),
        ),
        clipBehavior: Clip.antiAlias,
        child: CheckboxListTile(
          value: valor,
          onChanged: habilitado
              ? (nuevoValor) => alCambiar(nuevoValor ?? false)
              : null,
          activeColor: color,
          dense: true,
          controlAffinity: ListTileControlAffinity.leading,
          title: Text(
            titulo,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: habilitado ? color : _grisTexto,
            ),
          ),
          subtitle: Text(subtitulo, style: const TextStyle(fontSize: 11)),
        ),
      ),
    );
  }

  Widget _tarjetaTotal() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [_apexNavy, _apexNavyLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: _apexNavy.withValues(alpha: 0.2),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          _lineaTotal('Servicios', _subtotalServicios),
          const SizedBox(height: 4),
          _lineaTotal('Repuestos', _subtotalRepuestos),
          const Divider(color: Colors.white24, height: 18),
          _lineaTotal('Subtotal', _subtotal),
          if (_descuentoCombo > 0) ...[
            const SizedBox(height: 4),
            _lineaDescuento('Combo (-10%)', _descuentoCombo),
          ],
          if (_descuentoFrecuente) ...[
            const SizedBox(height: 4),
            _lineaDescuento('Cliente frecuente (-5%)', _descuentoCliente),
          ],
          const SizedBox(height: 8),
          Text(
            _moneda(_total),
            style: const TextStyle(
              fontSize: 31,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.5,
              color: Colors.white,
            ),
          ),
          Text(
            'Total estimado',
            style: TextStyle(
              fontSize: 12,
              color: Colors.white.withValues(alpha: 0.75),
            ),
          ),
        ],
      ),
    );
  }

  Widget _lineaTotal(String etiqueta, double monto) => Row(
        children: [
          Expanded(
            child: Text(
              etiqueta,
              style: const TextStyle(fontSize: 12, color: Colors.white70),
            ),
          ),
          Text(
            _moneda(monto),
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ],
      );

  Widget _lineaDescuento(String etiqueta, double monto) => Row(
        children: [
          Expanded(
            child: Text(
              etiqueta,
              style: const TextStyle(fontSize: 12, color: Color(0xFFBBF7D0)),
            ),
          ),
          Text(
            '-${_moneda(monto)}',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Color(0xFFBBF7D0),
            ),
          ),
        ],
      );

  void _aprobarOrden() {
    // 1. Verificar disponibilidad real de todos los repuestos seleccionados
    for (final entry in _repuestosSeleccionados.entries) {
      if (entry.key.stock < entry.value) {
        mostrarAviso(
          context,
          'Stock insuficiente para ${entry.key.nombre}.',
          tipo: TipoAviso.alerta,
        );
        return;
      }
    }

    // 2. Descontar inmediatamente del stock en inventario
    for (final entry in _repuestosSeleccionados.entries) {
      entry.key.stock -= entry.value;
    }

    final placa = widget.cita?.placa ?? 'SIN-PLACA';
    var numero = OrdenTrabajo.listaRAM.length + 1;
    String id;
    do {
      id = 'ORD-${numero.toString().padLeft(3, '0')}';
      numero++;
    } while (OrdenTrabajo.listaRAM.any((orden) => orden.id == id));

    final servicioPrincipal = _serviciosSeleccionados.isNotEmpty
        ? _serviciosSeleccionados.first.nombre
        : 'Mantenimiento General';

    if (widget.cita != null) {
      widget.cita!.estado = 'En proceso';
    }

    final orden = OrdenTrabajo(
      id: id,
      placa: placa,
      etapa: 1,
      total: _total,
      servicioNombre: servicioPrincipal,
      repuestosUsados: _repuestosSeleccionados.entries
          .expand((entry) => List.filled(entry.value, entry.key.nombre))
          .toList(),
    );
    OrdenTrabajo.listaRAM.add(orden);
    setState(() => _ordenAprobada = true);

    mostrarAviso(
      context,
      'Orden aprobada y stock descontado del inventario.',
      tipo: TipoAviso.exito,
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SimuladorReparacion(orden: orden),
      ),
    );
  }

  String _moneda(double monto) => 'Bs. ${monto.toStringAsFixed(2)}';

  String _fechaHora(Cita cita) {
    final dia = cita.fecha.day.toString().padLeft(2, '0');
    final mes = cita.fecha.month.toString().padLeft(2, '0');
    return '$dia/$mes/${cita.fecha.year} • ${cita.hora}';
  }
}