// PARTE DE: José Favio — TODO: conectar los KPIs y el menú con los datos reales del taller.

import 'package:flutter/material.dart';

import '../models/cliente.dart';
import '../models/servicio.dart';
import '../models/vehiculo.dart';

const Color _apexNavy = Color(0xFF182230);
const Color _apexRed = Color(0xFFD9381E);
const Color _apexGreen = Color(0xFF15803D);
const Color _grisTexto = Color(0xFF6B7280);

class InicioTaller extends StatelessWidget {
  const InicioTaller({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('APEX AUTO CARE')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 22, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _cabecera(),
            const SizedBox(height: 22),
            Row(
              children: [
                Expanded(
                  child: _kpi(
                    etiqueta: 'Servicios',
                    valor: Servicio.listaRAM.length,
                    icono: Icons.build_outlined,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _kpi(
                    etiqueta: 'Clientes',
                    valor: Cliente.listaRAM.length,
                    icono: Icons.people_outline,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _kpi(
                    etiqueta: 'Vehículos',
                    valor: Vehiculo.listaRAM.length,
                    icono: Icons.directions_car_outlined,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            _tituloSeccion('MENÚ PRINCIPAL'),
            const SizedBox(height: 12),
            _botonMenu(
              context,
              numero: '01',
              titulo: 'Catálogo de Servicios',
              subtitulo: '6 servicios con tarifa y tiempo estimado',
              ruta: '/servicios',
            ),
            _botonMenu(
              context,
              numero: '02',
              titulo: 'Tarifario y Cotizador (10%)',
              subtitulo: 'Selecciona varios trabajos y calcula el total',
              ruta: '/cotizador',
            ),
            _botonMenu(
              context,
              numero: '03',
              titulo: 'Horarios y Turnos',
              subtitulo: 'Ingreso, servicio y hora de entrega',
              ruta: '/horarios',
            ),
            _botonMenu(
              context,
              numero: '04',
              titulo: 'Gestión de Clientes (RAM)',
              subtitulo: 'Registro y búsqueda por CI',
              ruta: '/clientes',
              oscuro: false,
              acento: _apexRed,
            ),
            _botonMenu(
              context,
              numero: '05',
              titulo: 'Vehículos Vinculados (RAM)',
              subtitulo: 'Autos asociados al CI de su dueño',
              ruta: '/vehiculos',
              oscuro: false,
              acento: _apexGreen,
            ),
            const SizedBox(height: 10),
            _tarjetaHorario(),
            const SizedBox(height: 18),
            const Text(
              'Grupo 15 • Programación de Dispositivos Móviles I',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 11, color: _grisTexto),
            ),
          ],
        ),
      ),
    );
  }

  Widget _cabecera() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'SERVICIO AUTOMOTRIZ',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 2.4,
            color: _apexRed,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'APEX AUTO CARE',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.4,
            height: 1.05,
            color: _apexNavy,
          ),
        ),
        const SizedBox(height: 8),
        const Row(
          children: [
            Icon(Icons.location_on_outlined, size: 15, color: _grisTexto),
            SizedBox(width: 4),
            Text(
              'Miraflores • La Paz, Bolivia',
              style: TextStyle(fontSize: 12, color: _grisTexto),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          width: 64,
          height: 3,
          decoration: BoxDecoration(
            color: _apexRed,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }

  Widget _kpi({
    required String etiqueta,
    required int valor,
    required IconData icono,
  }) {
    return Container(
      height: 92,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$valor',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: _apexNavy,
                ),
              ),
              Icon(icono, size: 18, color: _apexRed),
            ],
          ),
          Text(
            etiqueta,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 11, color: _grisTexto),
          ),
        ],
      ),
    );
  }

  Widget _tituloSeccion(String texto) {
    return Text(
      texto,
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.8,
        color: _grisTexto,
      ),
    );
  }

  Widget _botonMenu(
    BuildContext context, {
    required String numero,
    required String titulo,
    required String subtitulo,
    required String ruta,
    bool oscuro = true,
    Color acento = _apexRed,
  }) {
    final Color fondo = oscuro ? _apexNavy : Colors.white;
    final Color colorTitulo = oscuro ? Colors.white : _apexNavy;
    final Color colorSecundario = oscuro ? Colors.white70 : _grisTexto;
    final Color fondoNumero = oscuro
        ? Colors.white.withValues(alpha: 0.12)
        : acento.withValues(alpha: 0.12);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: fondo,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => Navigator.pushNamed(context, ruta),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: oscuro ? Colors.transparent : acento,
                width: 1.4,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: fondoNumero,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    numero,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: oscuro ? Colors.white : acento,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        titulo,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: colorTitulo,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitulo,
                        style: TextStyle(
                          fontSize: 11,
                          color: colorSecundario,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right, color: colorSecundario),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _tarjetaHorario() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: const Row(
        children: [
          Icon(Icons.schedule, color: _apexNavy),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Lun–Vie: 08:30–18:30 • Sáb: 08:00–13:00 • Offline',
              style: TextStyle(
                fontSize: 12,
                height: 1.4,
                color: Color(0xFF374151),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
