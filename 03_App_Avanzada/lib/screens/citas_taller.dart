import 'package:flutter/material.dart';

import '../models/cita.dart';

// PALETA DE COLORES
const Color _apexNavy = Color(0xFF182230);
const Color _apexNavyLight = Color(0xFF243449);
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
  int _citaSeleccionada = 0;

  @override
  Widget build(BuildContext context) {
    final citas = Cita.listaRAM;

    final Cita? seleccionada = citas.isNotEmpty
        ? citas[_citaSeleccionada.clamp(0, citas.length - 1)]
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
        leadingWidth: 86,
        leading: Padding(
          padding: const EdgeInsets.only(left: 10, top: 8, bottom: 8),
          child: InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: () => Navigator.pop(context),
            child: Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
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
                    'Citas de ejemplo en RAM:',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: _grisTexto,
                    ),
                  ),
                ),
                Text(
                  '(${citas.length})',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: _grisTexto,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // LISTA DE CITAS
            if (citas.isEmpty)
              _sinCitas()
            else
              ...List.generate(citas.length, (index) {
                final cita = citas[index];

                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _tarjetaCita(
                    cita,
                    seleccionada: _citaSeleccionada == index,
                    onTap: () {
                      setState(() {
                        _citaSeleccionada = index;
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

            const Text(
              'Datos de ejemplo almacenados en memoria RAM.',
              textAlign: TextAlign.center,
              style: TextStyle(color: _grisTexto, fontSize: 11),
            ),
          ],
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
            'Nueva cita (Datos precargados)',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: _apexNavy,
            ),
          ),

          const SizedBox(height: 12),

          if (cita == null) ...[
            const Text(
              'No hay citas disponibles en RAM.',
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
                    'Datos precargados disponibles',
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

            // BOTON DE REGISTRO VISUAL
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Las citas de ejemplo ya están cargadas en RAM.',
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.add, size: 19),
                label: const Text(
                  'Registrar Cita en RAM',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _apexNavy,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(11),
                  ),
                ),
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
}
