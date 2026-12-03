import 'package:flutter/material.dart';

import '../models/cita.dart';
import '../models/repuesto.dart';

const Color _apexNavy = Color(0xFF182230);
const Color _apexRed = Color(0xFFD9381E);
const Color _apexGreen = Color(0xFF15803D);
const Color _apexAmber = Color(0xFFEAB308);
const Color _apexBackground = Color(0xFFF7F8FA);
const Color _grisTexto = Color(0xFF6B7280);
const Color _grisBorde = Color(0xFFE5E7EB);

class InicioAvanzada extends StatelessWidget {
  const InicioAvanzada({super.key});

  void _abrirModulo(BuildContext context, String ruta) {
    Navigator.pushNamed(context, ruta);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _apexBackground,
      appBar: AppBar(
        backgroundColor: _apexNavy,
        foregroundColor: Colors.white,
        title: const Text('APEX AUTO CARE'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
          children: [
            const Text(
              'CONTROL DEL TALLER',
              style: TextStyle(
                color: _apexRed,
                fontSize: 11,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.8,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Buenos días',
              style: TextStyle(
                color: _apexNavy,
                fontSize: 25,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 3),
            const Text(
              'Miraflores • La Paz, Bolivia',
              style: TextStyle(color: _grisTexto, fontSize: 13),
            ),
            const SizedBox(height: 18),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.75,
              children: [
                _Indicador(
                  valor: '${Cita.listaRAM.length}',
                  etiqueta: 'Citas en agenda',
                  icono: Icons.calendar_month_outlined,
                  color: _apexNavy,
                ),
                const _Indicador(
                  valor: '1',
                  etiqueta: 'Auto en reparación',
                  icono: Icons.directions_car_outlined,
                  color: _apexGreen,
                ),
                _Indicador(
                  valor: '${Repuesto.totalAlertas}',
                  etiqueta: 'Alertas de stock',
                  icono: Icons.warning_amber_rounded,
                  color: _apexAmber,
                ),
                const _Indicador(
                  valor: 'Bs. 1.995',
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
              onTap: () => _abrirModulo(context, '/citas'),
              oscuro: true,
            ),
            _Modulo(
              numero: '02',
              titulo: 'Inventario de Repuestos',
              detalle: 'Controla existencias y productos',
              icono: Icons.inventory_2_outlined,
              onTap: () => _abrirModulo(context, '/repuestos'),
            ),
            _Modulo(
              numero: '03',
              titulo: 'Simulador de Reparación',
              detalle: 'Sigue el avance del trabajo en curso',
              icono: Icons.build_circle_outlined,
              onTap: () => _abrirModulo(context, '/simulador'),
            ),
            _Modulo(
              numero: '04',
              titulo: 'Reportes e Ingresos',
              detalle: 'Consulta el movimiento del taller',
              icono: Icons.bar_chart_rounded,
              onTap: () => _abrirModulo(context, '/reportes'),
            ),
            _Modulo(
              numero: '05',
              titulo: 'Catálogo, Clientes y Autos',
              detalle: 'Herramientas de atención al cliente',
              icono: Icons.people_alt_outlined,
              onTap: () => _abrirModulo(context, '/intermedia'),
              acento: _apexGreen,
            ),
            const SizedBox(height: 8),
            _tarjetaTrabajoActual(),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        onDestinationSelected: (index) {
          const rutas = ['/', '/citas', '/repuestos', '/reportes'];
          if (index > 0) {
            _abrirModulo(context, rutas[index]);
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

  Widget _tarjetaTrabajoActual() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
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
            child: const Icon(Icons.directions_car_outlined, color: _apexGreen),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'EN TALLER',
                  style: TextStyle(
                    color: _apexGreen,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Toyota Corolla • 4821-KLP',
                  style: TextStyle(
                    color: _apexNavy,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Cambio de aceite y frenos',
                  style: TextStyle(color: _grisTexto, fontSize: 11),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: _grisTexto),
        ],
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
      padding: const EdgeInsets.all(12),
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
                      fontSize: compacto ? 20 : 26,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
              Icon(icono, color: color, size: 19),
            ],
          ),
          Text(
            etiqueta,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: _grisTexto, fontSize: 11),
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
