import 'package:flutter/material.dart';

import '../models/cita.dart';

// PALETA DE COLORES
const Color _apexNavy = Color(0xFF182230);
const Color _apexOrange = Color(0xFFE23B20);
const Color _apexGreen = Color(0xFF15803D);
const Color _fondoSuave = Color(0xFFF4F5F7);
const Color _grisTexto = Color(0xFF68717D);
const Color _grisBorde = Color(0xFFDDE1E6);

class CitasTaller extends StatefulWidget {
  const CitasTaller({super.key});

  @override
  State<CitasTaller> createState() => _CitasTallerState();
}

class _CitasTallerState extends State<CitasTaller> {
  final TextEditingController _busquedaController = TextEditingController();
  String _busqueda = '';
  Cita? _citaSeleccionada = Cita.listaRAM.isEmpty ? null : Cita.listaRAM.first;

  List<Cita> get _citasFiltradas {
    final consulta = _busqueda.trim().toLowerCase();
    if (consulta.isEmpty) {
      return Cita.listaRAM;
    }

    return Cita.listaRAM.where((cita) {
      return cita.cliente.toLowerCase().contains(consulta) ||
          cita.vehiculo.toLowerCase().contains(consulta) ||
          cita.placa.toLowerCase().contains(consulta) ||
          cita.servicio.toLowerCase().contains(consulta);
    }).toList();
  }

  @override
  void dispose() {
    _busquedaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final citas = Cita.listaRAM;
    final citasFiltradas = _citasFiltradas;

    final Cita? seleccionada = citasFiltradas.contains(_citaSeleccionada)
        ? _citaSeleccionada
        : null;

    final Cita? primeraCita = citas.isNotEmpty ? citas.first : null;

    return Scaffold(
      backgroundColor: _fondoSuave,

      // BARRA SUPERIOR
      appBar: AppBar(
        backgroundColor: _apexNavy,
        foregroundColor: Colors.white,
        surfaceTintColor: _apexNavy,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          tooltip: 'Volver',
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
        ),
        title: const Text(
          'Agendar y Ver Citas',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 18),
          children: [
            // FORMULARIO DE NUEVA CITA
            _tarjetaNuevaCita(primeraCita),

            const SizedBox(height: 16),

            // TITULO DE CITAS
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Próximas citas',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: _grisTexto,
                    ),
                  ),
                ),
                Text(
                  '(${citasFiltradas.length})',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: _grisTexto,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            _campoBusqueda(),

            const SizedBox(height: 10),

            if (citas.isEmpty)
              _sinCitas()
            else if (citasFiltradas.isEmpty)
              _sinResultados()
            else
              ...citasFiltradas.map((cita) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _tarjetaCita(
                    cita,
                    seleccionada: _citaSeleccionada == cita,
                    onTap: () {
                      setState(() {
                        _citaSeleccionada = cita;
                      });
                    },
                  ),
                );
              }),

            const SizedBox(height: 8),

            // BOTON INFERIOR
            SizedBox(
              width: double.infinity,
              height: 58,
              child: ElevatedButton(
                onPressed: seleccionada == null
                    ? null
                    : () {
                        Navigator.pushNamed(context, '/presupuesto');
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _apexOrange,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: Colors.grey.shade300,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(13),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Cotizar Orden Seleccionada',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.chevron_right, size: 21),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  Widget _campoBusqueda() {
    return TextField(
      controller: _busquedaController,
      onChanged: (valor) {
        setState(() {
          _busqueda = valor;
        });
      },
      decoration: InputDecoration(
        hintText: 'Buscar por cliente, vehículo o placa',
        prefixIcon: const Icon(Icons.search, color: _grisTexto),
        suffixIcon: _busqueda.isEmpty
            ? null
            : IconButton(
                tooltip: 'Limpiar búsqueda',
                onPressed: () {
                  _busquedaController.clear();
                  setState(() {
                    _busqueda = '';
                  });
                },
                icon: const Icon(Icons.close, color: _grisTexto),
              ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _grisBorde),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _grisBorde),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _apexNavy, width: 1.4),
        ),
      ),
    );
  }

  // TARJETA SUPERIOR
  Widget _tarjetaNuevaCita(Cita? cita) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _grisBorde, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Agendar una cita',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: _apexNavy,
            ),
          ),

          const SizedBox(height: 12),

          if (cita == null) ...[
            const Text(
              'No hay horarios disponibles por ahora.',
              style: TextStyle(color: _grisTexto),
            ),
          ] else ...[
            _campoDato(Icons.person_outline, 'Cliente: ${cita.cliente} '),

            const SizedBox(height: 8),

            _campoDato(
              Icons.directions_car_outlined,
              'Vehículo: ${cita.vehiculo} (${cita.placa})',
            ),

            const SizedBox(height: 8),

            _campoDato(
              Icons.build_outlined,
              'Servicio: ${cita.servicio} • ${cita.hora}',
            ),

            const SizedBox(height: 10),

            const Row(
              children: [
                Icon(Icons.check_circle, size: 17, color: _apexGreen),
                SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Horario disponible',
                    style: TextStyle(
                      color: _apexGreen,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Container(
              width: double.infinity,
              height: 50,
              decoration: BoxDecoration(
                color: _apexNavy,
                borderRadius: BorderRadius.circular(11),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add, size: 19, color: Colors.white),
                  SizedBox(width: 8),
                  Text(
                    'Registrar cita',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  // CAMPOS DEL FORMULARIO
  Widget _campoDato(IconData icono, String texto) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FB),
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: _grisBorde),
      ),
      child: Row(
        children: [
          Icon(icono, size: 17, color: _grisTexto),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              texto,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: _apexNavy,
              ),
            ),
          ),
          const Icon(Icons.keyboard_arrow_down, size: 18, color: _grisTexto),
        ],
      ),
    );
  }

  // TARJETAS DE CITAS
  Widget _tarjetaCita(
    Cita cita, {
    required bool seleccionada,
    required VoidCallback onTap,
  }) {
    final bool confirmada = cita.estado.toLowerCase() == 'confirmada';

    final Color colorEstado = confirmada ? _apexGreen : _grisTexto;

    final Color fondoEstado = confirmada
        ? const Color(0xFFDCFCE7)
        : const Color(0xFFF3F4F6);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(13),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(13),
          border: Border.all(
            color: seleccionada ? const Color(0xFFC96A56) : _grisBorde,
            width: seleccionada ? 1.8 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${cita.hora} • ${cita.vehiculo} (${cita.placa})',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: _apexNavy,
                    ),
                  ),
                ),
                if (seleccionada)
                  const Icon(Icons.check_circle, size: 17, color: _apexOrange),
              ],
            ),

            const SizedBox(height: 6),

            Row(
              children: [
                Expanded(
                  child: Text(
                    '${cita.cliente} • ${cita.servicio}',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      color: _grisTexto,
                      height: 1.4,
                    ),
                  ),
                ),

                const SizedBox(width: 5),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: fondoEstado,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    cita.estado.toUpperCase(),
                    style: TextStyle(
                      color: colorEstado,
                      fontSize: 8,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ESTADO VACIO
  Widget _sinCitas() {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _grisBorde),
      ),
      child: const Column(
        children: [
          Icon(Icons.calendar_month_outlined, size: 35, color: _grisTexto),
          SizedBox(height: 8),
          Text(
            'No hay citas registradas',
            style: TextStyle(fontWeight: FontWeight.w700, color: _apexNavy),
          ),
        ],
      ),
    );
  }

  Widget _sinResultados() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _grisBorde),
      ),
      child: const Column(
        children: [
          Icon(Icons.search_off, size: 32, color: _grisTexto),
          SizedBox(height: 8),
          Text(
            'No encontramos citas con esos datos.',
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.w600, color: _apexNavy),
          ),
        ],
      ),
    );
  }
}
