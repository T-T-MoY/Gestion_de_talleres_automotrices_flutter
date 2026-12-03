import 'package:flutter/material.dart';

const Color _apexNavy = Color(0xFF182230);
const Color _apexRed = Color(0xFFD9381E);
const Color _apexGreen = Color(0xFF15803D);
const Color _apexBackground = Color(0xFFF7F8FA);
const Color _grisTexto = Color(0xFF6B7280);
const Color _grisBorde = Color(0xFFE5E7EB);

const List<String> _etapas = [
  'Recepción e inventario',
  'Diagnóstico técnico',
  'Cambio de aceite y frenos',
  'Control de calidad y entrega',
];

class SimuladorReparacion extends StatefulWidget {
  const SimuladorReparacion({super.key});

  @override
  State<SimuladorReparacion> createState() => _SimuladorReparacionState();
}

class _SimuladorReparacionState extends State<SimuladorReparacion> {
  int _etapaActual = 3;

  double get _progreso => _etapaActual / _etapas.length;

  void _avanzarEtapa() {
    if (_etapaActual < _etapas.length) {
      setState(() {
        _etapaActual++;
      });
    }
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
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: _grisBorde),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.directions_car_outlined,
                    color: _apexNavy,
                    size: 28,
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Toyota Corolla',
                          style: TextStyle(
                            color: _apexNavy,
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Placa 4821-KLP • Orden #014',
                          style: TextStyle(color: _grisTexto, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right, color: _grisTexto),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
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
            ),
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
            const SizedBox(height: 8),
            SizedBox(
              height: 50,
              child: ElevatedButton(
                onPressed: _etapaActual < _etapas.length ? _avanzarEtapa : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _apexNavy,
                  disabledBackgroundColor: _apexGreen,
                  foregroundColor: Colors.white,
                  disabledForegroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  _etapaActual < _etapas.length
                      ? 'Avanzar a etapa ${_etapaActual + 1}'
                      : 'Reparación finalizada',
                  style: const TextStyle(fontWeight: FontWeight.w700),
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
          ],
        ),
      ),
    );
  }

  Widget _tarjetaEtapa(int indice) {
    final etapa = indice + 1;
    final completada = etapa < _etapaActual;
    final activa = etapa == _etapaActual;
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
}
