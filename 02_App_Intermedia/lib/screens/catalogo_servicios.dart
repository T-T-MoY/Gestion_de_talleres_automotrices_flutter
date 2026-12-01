// PARTE DE: Cristhian — TODO: CatalogoServicios con 10 servicios, buscador y ficha técnica.

import 'package:flutter/material.dart';

import '../models/servicio.dart';

const Color _apexNavy = Color(0xFF182230);
const Color _apexRed = Color(0xFFD9381E);
const Color _apexGreen = Color(0xFF15803D);
const Color _grisTexto = Color(0xFF6B7280);
const Color _grisBorde = Color(0xFFE5E7EB);
const Color _grisFondo = Color(0xFFF5F6F8);

class CatalogoServicios extends StatefulWidget {
  const CatalogoServicios({super.key});

  @override
  State<CatalogoServicios> createState() => _CatalogoServiciosState();
}

class _CatalogoServiciosState extends State<CatalogoServicios> {
  final TextEditingController _filtroController = TextEditingController();
  String _textoBusqueda = '';
  late Servicio _servicioSeleccionado;

  @override
  void initState() {
    super.initState();
    _servicioSeleccionado = Servicio.listaRAM.first;
  }

  @override
  void dispose() {
    _filtroController.dispose();
    super.dispose();
  }

  List<Servicio> get _serviciosFiltrados {
    if (_textoBusqueda.trim().isEmpty) {
      return Servicio.listaRAM;
    }
    final consulta = _textoBusqueda.toLowerCase();
    return Servicio.listaRAM.where((s) {
      return s.nombre.toLowerCase().contains(consulta) ||
          s.categoria.toLowerCase().contains(consulta);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final filtrados = _serviciosFiltrados;
    final total = Servicio.listaRAM.length;

    return Scaffold(
      backgroundColor: _grisFondo,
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
              child: const Text(
                'Inicio',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
        title: const Text('Servicios del Taller'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.build_circle_outlined,
                      color: Colors.white,
                      size: 14,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      '$total',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Buscador
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: TextField(
              controller: _filtroController,
              onChanged: (valor) {
                setState(() {
                  _textoBusqueda = valor;
                });
              },
              decoration: InputDecoration(
                hintText: 'Filtrar servicio o categoría...',
                hintStyle: const TextStyle(fontSize: 14, color: _grisTexto),
                prefixIcon: const Icon(Icons.search, color: _grisTexto),
                suffixIcon: _textoBusqueda.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close, color: _grisTexto),
                        onPressed: () {
                          _filtroController.clear();
                          setState(() {
                            _textoBusqueda = '';
                          });
                        },
                      )
                    : null,
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: _grisBorde),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: _grisBorde),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: _apexNavy, width: 1.5),
                ),
              ),
            ),
          ),

          // Contador de resultados
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
            child: Row(
              children: [
                const Icon(Icons.tune, size: 12, color: _grisTexto),
                const SizedBox(width: 5),
                Text(
                  filtrados.length == total
                      ? '$total servicios disponibles'
                      : 'Mostrando ${filtrados.length} de $total servicios',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: _grisTexto,
                  ),
                ),
              ],
            ),
          ),

          // Lista
          Expanded(
            child: filtrados.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 56,
                          color: _grisTexto.withValues(alpha: 0.4),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'No se encontraron servicios',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: _apexNavy,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Prueba con otro nombre o categoría.',
                          style: TextStyle(fontSize: 13, color: _grisTexto),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    itemCount: filtrados.length,
                    itemBuilder: (context, index) {
                      final servicio = filtrados[index];
                      final estaSeleccionado =
                          servicio.nombre == _servicioSeleccionado.nombre;

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(14),
                            onTap: () {
                              setState(() {
                                _servicioSeleccionado = servicio;
                              });
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 180),
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: estaSeleccionado
                                    ? const Color(0xFFF8FAFC)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: estaSeleccionado
                                      ? _apexNavy
                                      : _grisBorde,
                                  width: estaSeleccionado ? 1.8 : 1,
                                ),
                                boxShadow: estaSeleccionado
                                    ? [
                                        BoxShadow(
                                          color: _apexNavy.withValues(
                                            alpha: 0.08,
                                          ),
                                          blurRadius: 10,
                                          offset: const Offset(0, 3),
                                        ),
                                      ]
                                    : null,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Chip de categoría + check
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 3,
                                        ),
                                        decoration: BoxDecoration(
                                          color: _apexNavy.withValues(
                                            alpha: 0.07,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        child: Text(
                                          servicio.categoria,
                                          style: const TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w700,
                                            letterSpacing: 0.3,
                                            color: _apexNavy,
                                          ),
                                        ),
                                      ),
                                      const Spacer(),
                                      if (estaSeleccionado)
                                        const Icon(
                                          Icons.check_circle,
                                          size: 18,
                                          color: _apexNavy,
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  // Nombre
                                  Text(
                                    servicio.nombre,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: _apexNavy,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  // Duración + precio
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.schedule,
                                        size: 14,
                                        color: _grisTexto,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        '${servicio.minutos} min',
                                        style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: _grisTexto,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Container(
                                        width: 1,
                                        height: 12,
                                        color: _grisBorde,
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Text(
                                          'Bs. ${servicio.tarifa.toStringAsFixed(0)}',
                                          style: const TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w800,
                                            color: _apexRed,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),

          // Ficha técnica inferior
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(16, 6, 16, 10),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: const Color(0xFFD1D5DB),
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: _apexRed.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.build_circle_outlined,
                            size: 12,
                            color: _apexRed,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            _servicioSeleccionado.categoria.toUpperCase(),
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.8,
                              color: _apexRed,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    Text(
                      'Bs. ${_servicioSeleccionado.tarifa.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: _apexRed,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  _servicioSeleccionado.nombre,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: _apexNavy,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.schedule,
                      size: 14,
                      color: _grisTexto,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Duración estimada: ${_servicioSeleccionado.minutos} min',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: _grisTexto,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Divider(color: _grisBorde, height: 1),
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.description_outlined,
                      size: 16,
                      color: _apexNavy,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _servicioSeleccionado.descripcion,
                        style: const TextStyle(
                          fontSize: 13,
                          height: 1.35,
                          color: Color(0xFF374151),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: _apexGreen.withValues(alpha: 0.07),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.lightbulb_outline,
                        size: 16,
                        color: _apexGreen,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Tip: ${_servicioSeleccionado.consejo}',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: _apexGreen,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              '${Servicio.listaRAM.length} servicios migrados desde ScreenServicios',
              style: const TextStyle(fontSize: 11, color: _grisTexto),
            ),
          ),
        ],
      ),
    );
  }
}