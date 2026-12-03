// PARTE DE: Richy — CotizadorServicios: checkboxes desde Servicio.listaRAM, combo >=3 con 10% de descuento y botón Limpiar.

import 'package:flutter/material.dart';

import '../models/servicio.dart';

const Color _apexNavy = Color(0xFF182230);
const Color _apexRed = Color(0xFFD9381E);
const Color _apexGreen = Color(0xFF15803D);
const Color _apexBackground = Color(0xFFF7F8FA);
const Color _grisTexto = Color(0xFF6B7280);
const Color _grisBorde = Color(0xFFE5E7EB);

class CotizadorServicios extends StatefulWidget {
  const CotizadorServicios({super.key});

  @override
  State<CotizadorServicios> createState() => _CotizadorServiciosState();
}

class _CotizadorServiciosState extends State<CotizadorServicios> {
  final Set<int> _indicesSeleccionados = <int>{};

  double get _subtotal {
    double suma = 0;
    for (final i in _indicesSeleccionados) {
      if (i >= 0 && i < Servicio.listaRAM.length) {
        suma += Servicio.listaRAM[i].tarifa;
      }
    }
    return suma;
  }

  int get _minutosTotales {
    int suma = 0;
    for (final i in _indicesSeleccionados) {
      if (i >= 0 && i < Servicio.listaRAM.length) {
        suma += Servicio.listaRAM[i].minutos;
      }
    }
    return suma;
  }

  bool get _aplicaDescuento => _indicesSeleccionados.length >= 3;

  double get _descuento => _aplicaDescuento ? _subtotal * 0.10 : 0.0;

  double get _totalFinal => _subtotal - _descuento;

  void _alternarServicio(int index) {
    setState(() {
      if (_indicesSeleccionados.contains(index)) {
        _indicesSeleccionados.remove(index);
      } else {
        _indicesSeleccionados.add(index);
      }
    });
  }

  void _limpiarSeleccion() {
    setState(() {
      _indicesSeleccionados.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final servicios = Servicio.listaRAM;
    final cantidad = _indicesSeleccionados.length;

    return Scaffold(
      backgroundColor: _apexBackground,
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
        title: const Text('Tarifario y Cotizador'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
              children: [
                const Text(
                  'Marca los trabajos que necesitas:',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: _grisTexto,
                  ),
                ),
                const SizedBox(height: 10),
                if (servicios.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: _grisBorde),
                    ),
                    child: const Text(
                      'No hay servicios disponibles en este momento.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 13, color: _grisTexto),
                    ),
                  )
                else
                  ...List.generate(servicios.length, (index) {
                    final servicio = servicios[index];
                    final seleccionado = _indicesSeleccionados.contains(index);

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Material(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () => _alternarServicio(index),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: seleccionado ? _apexNavy : _grisBorde,
                                width: seleccionado ? 1.6 : 1,
                              ),
                            ),
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: Checkbox(
                                    value: seleccionado,
                                    onChanged: (_) => _alternarServicio(index),
                                    activeColor: _apexNavy,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        servicio.nombre,
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: seleccionado
                                              ? FontWeight.w700
                                              : FontWeight.w500,
                                          color: _apexNavy,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        '${servicio.minutos} min • ${servicio.categoria}',
                                        style: const TextStyle(
                                          fontSize: 11,
                                          color: _grisTexto,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Bs. ${servicio.tarifa.toStringAsFixed(0)}',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: seleccionado ? _apexRed : _apexNavy,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
              ],
            ),
          ),

          // Panel inferior con resumen de cotización y botón limpiar
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: _grisBorde)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: _apexNavy,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Text(
                        _aplicaDescuento
                            ? '$cantidad SERVICIOS • DTO. COMBO 10% (-Bs. ${_descuento.toStringAsFixed(0)})'
                            : cantidad == 0
                            ? 'SIN SERVICIOS SELECCIONADOS • 10% DTO. DESDE 3'
                            : '$cantidad ${cantidad == 1 ? 'SERVICIO' : 'SERVICIOS'} • FALTA ${3 - cantidad} PARA 10% DTO.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.6,
                          color: _aplicaDescuento
                              ? const Color(0xFF4ADE80)
                              : Colors.white70,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Bs. ${_totalFinal.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Tiempo aprox.: $_minutosTotales min • Incluye mano de obra',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                OutlinedButton(
                  onPressed: cantidad > 0 ? _limpiarSeleccion : null,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    backgroundColor: cantidad > 0
                        ? const Color(0xFFF0FDF4)
                        : const Color(0xFFF9FAFB),
                    foregroundColor: _apexGreen,
                    disabledForegroundColor: _grisTexto,
                    side: BorderSide(
                      color: cantidad > 0 ? _apexGreen : _grisBorde,
                      width: 1.4,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Limpiar selección',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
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
