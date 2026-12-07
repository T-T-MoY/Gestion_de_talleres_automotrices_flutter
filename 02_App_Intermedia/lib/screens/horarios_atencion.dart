import 'package:flutter/material.dart';

import '../models/servicio.dart';

const Color _navy = Color(0xFF182230);
const Color _green = Color(0xFF398D65);
const Color _red = Color(0xFFD9381E);
const Color _background = Color(0xFFF4F6F8);
const Color _greyText = Color(0xFF68717D);
const Color _border = Color(0xFFDCE1E6);

const String _diaSemana = 'Lunes a Viernes';
const String _diaSabado = 'Sábado';
const String _diaDomingo = 'Domingo';

const List<String> _dias = [_diaSemana, _diaSabado, _diaDomingo];

const List<String> _horasSemana = [
  '08:30',
  '10:00',
  '11:30',
  '14:30',
  '16:30',
  '18:00',
];

const List<String> _horasSabado = ['08:30', '10:00', '11:30'];

class HorariosAtencion extends StatefulWidget {
  const HorariosAtencion({super.key});

  @override
  State<HorariosAtencion> createState() => _HorariosAtencionState();
}

class _HorariosAtencionState extends State<HorariosAtencion> {
  String _diaSeleccionado = _diaSemana;
  String _horaSeleccionada = _horasSemana.first;

  late Servicio _servicioSeleccionado;

  bool _mostrarResultado = true;

  /// Turnos registrados en memoria (RAM).
  static final List<_Turno> _turnosRegistrados = [];

  @override
  void initState() {
    super.initState();
    _servicioSeleccionado = Servicio.listaRAM.first;
  }

  bool get _esSabado => _diaSeleccionado == _diaSabado;

  bool get _esDomingo => _diaSeleccionado == _diaDomingo;

  List<String> get _horasDisponibles => _esSabado ? _horasSabado : _horasSemana;

  int get _cierreMinutos => _esSabado ? 13 * 60 : 18 * 60 + 30;

  String get _cierreTexto => _esSabado ? '13:00' : '18:30';

  int get _horaEntregaMinutos =>
      _aMinutos(_horaSeleccionada) + _servicioSeleccionado.minutos;

  bool get _superaCierre => _horaEntregaMinutos > _cierreMinutos;

  String get _horaEntrega => _aHora(_horaEntregaMinutos);

  int _aMinutos(String hora) {
    final partes = hora.split(':');
    return int.parse(partes[0]) * 60 + int.parse(partes[1]);
  }

  String _aHora(int minutos) {
    final hora = (minutos ~/ 60) % 24;
    final minuto = minutos % 60;

    return '${hora.toString().padLeft(2, '0')}:'
        '${minuto.toString().padLeft(2, '0')}';
  }

  void _cambiarDia(String? dia) {
    if (dia == null) return;

    setState(() {
      _diaSeleccionado = dia;

      if (!_horasDisponibles.contains(_horaSeleccionada)) {
        _horaSeleccionada = _horasDisponibles.first;
      }

      _mostrarResultado = false;
    });
  }

  void _cambiarHora(String? hora) {
    if (hora == null) return;

    setState(() {
      _horaSeleccionada = hora;
      _mostrarResultado = false;
    });
  }

  void _cambiarServicio(Servicio? servicio) {
    if (servicio == null) return;

    setState(() {
      _servicioSeleccionado = servicio;
      _mostrarResultado = false;
    });
  }

  void _registrarTurno() {
    if (_esDomingo || _superaCierre) return;

    setState(() {
      _mostrarResultado = true;
      _turnosRegistrados.add(
        _Turno(
          dia: _diaSeleccionado,
          hora: _horaSeleccionada,
          servicio: _servicioSeleccionado.nombre,
          entrega: _horaEntrega,
        ),
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Turno registrado correctamente'),
        backgroundColor: _green,
      ),
    );
  }

  InputDecoration _decoracion(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        color: Color(0xFF303944),
        fontSize: 13,
        fontWeight: FontWeight.w600,
      ),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: _border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: _border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: _navy, width: 1.4),
      ),
    );
  }

  Widget _campoDia() {
    return DropdownButtonFormField<String>(
      initialValue: _diaSeleccionado,
      isExpanded: true,
      icon: const Icon(Icons.keyboard_arrow_down, color: _navy),
      decoration: _decoracion('Día de atención'),
      items: _dias.map((dia) {
        return DropdownMenuItem(
          value: dia,
          child: Text(
            'Día: $dia',
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: _navy,
            ),
          ),
        );
      }).toList(),
      onChanged: _cambiarDia,
    );
  }

  Widget _campoHora() {
    return DropdownButtonFormField<String>(
      initialValue: _horaSeleccionada,
      isExpanded: true,
      icon: const Icon(Icons.keyboard_arrow_down, color: _navy),
      decoration: _decoracion('Hora de ingreso'),
      items: _horasDisponibles.map((hora) {
        return DropdownMenuItem(
          value: hora,
          child: Text(
            'Ingreso: $hora hrs',
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: _navy,
            ),
          ),
        );
      }).toList(),
      onChanged: _esDomingo ? null : _cambiarHora,
    );
  }

  Widget _campoServicio() {
    return DropdownButtonFormField<Servicio>(
      initialValue: _servicioSeleccionado,
      isExpanded: true,
      icon: const Icon(Icons.keyboard_arrow_down, color: _navy),
      decoration: _decoracion('Servicio'),
      items: Servicio.listaRAM.map((servicio) {
        return DropdownMenuItem(
          value: servicio,
          child: Text(
            'Servicio: ${servicio.nombre} '
            '(${servicio.minutos} min)',
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: _navy,
            ),
          ),
        );
      }).toList(),
      onChanged: _esDomingo ? null : _cambiarServicio,
    );
  }

  Widget _botonCalcular() {
    return SizedBox(
      height: 46,
      child: ElevatedButton(
        onPressed: _esDomingo
            ? null
            : () {
                setState(() {
                  _mostrarResultado = true;
                });
              },
        style: ElevatedButton.styleFrom(
          backgroundColor: _navy,
          disabledBackgroundColor: Colors.grey.shade400,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: const Text(
          'Calcular hora de entrega',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _botonRegistrar() {
    final habilitado = !_esDomingo && !_superaCierre;

    return SizedBox(
      height: 46,
      child: ElevatedButton(
        onPressed: habilitado ? _registrarTurno : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: _green,
          disabledBackgroundColor: Colors.grey.shade400,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: const Text(
          'Registrar turno',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _tarjetaResultado() {
    final excede = _superaCierre;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: excede ? _red : _green, width: 2),
      ),
      child: Column(
        children: [
          Text(
            '$_horaEntrega hrs.',
            style: const TextStyle(
              fontSize: 29,
              fontWeight: FontWeight.w800,
              color: _navy,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                excede ? Icons.warning_amber_rounded : Icons.check_circle,
                color: excede ? _red : _green,
                size: 17,
              ),
              const SizedBox(width: 5),
              Flexible(
                child: Text(
                  excede
                      ? 'SUPERA EL HORARIO DE ATENCIÓN'
                      : 'ENTREGA ESTIMADA EN EL DÍA',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: excede ? _red : _green,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          Text(
            excede
                ? 'Elige una hora más temprana.'
                : 'Alcanza dentro de la jornada laboral.',
            textAlign: TextAlign.center,
            style: const TextStyle(color: _greyText, fontSize: 11),
          ),
          if (excede) ...[
            const SizedBox(height: 8),
            Text(
              'El taller cierra a las $_cierreTexto.',
              style: const TextStyle(
                color: _red,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _tarjetaDomingo() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: _red),
      ),
      child: const Column(
        children: [
          Icon(Icons.event_busy, color: _red, size: 28),
          SizedBox(height: 8),
          Text(
            'DOMINGO: TALLER CERRADO',
            style: TextStyle(
              color: _red,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
          SizedBox(height: 5),
          Text(
            'No hay atención durante este día.',
            style: TextStyle(color: _greyText, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _tarjetaTurnos() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: const Color(0xFFE5E8EC)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'TURNOS REGISTRADOS (${_turnosRegistrados.length})',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: _navy,
            ),
          ),
          const SizedBox(height: 9),
          if (_turnosRegistrados.isEmpty)
            const Text(
              'Aún no hay turnos registrados.',
              style: TextStyle(fontSize: 12, color: _greyText),
            )
          else
            ..._turnosRegistrados.reversed.map(_filaTurno),
        ],
      ),
    );
  }

  Widget _filaTurno(_Turno turno) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FB),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: _border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${turno.dia} • ${turno.hora} hrs',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: _navy,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            turno.servicio,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 11, color: _greyText),
          ),
          const SizedBox(height: 2),
          Text(
            'Entrega estimada: ${turno.entrega} hrs',
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: _green,
            ),
          ),
        ],
      ),
    );
  }

  Widget _tarjetaJornada() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: const Color(0xFFE5E8EC)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'JORNADA SEMANAL (TALLER)',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: _navy,
            ),
          ),
          const SizedBox(height: 9),
          _filaJornada('Lun–Vie:', '08:30–12:30 / 14:30–18:30'),
          const SizedBox(height: 6),
          _filaJornada('Sábado:', '08:00–13:00 (Continuo)'),
          const SizedBox(height: 6),
          _filaJornada('Almuerzo:', '12:30–14:30: no se trabaja'),
          const SizedBox(height: 6),
          _filaJornada('Domingo:', 'Cerrado (Sin atención)', rojo: true),
        ],
      ),
    );
  }

  Widget _filaJornada(String titulo, String detalle, {bool rojo = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '• ',
          style: TextStyle(fontSize: 12, color: rojo ? _red : _greyText),
        ),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: TextStyle(fontSize: 11, color: rojo ? _red : _greyText),
              children: [
                TextSpan(
                  text: '$titulo ',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                TextSpan(text: detalle),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _botonInicio(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, top: 7, bottom: 7),
      child: TextButton(
        onPressed: () => Navigator.pop(context),
        style: TextButton.styleFrom(
          backgroundColor: Colors.white.withValues(alpha: 0.10),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.arrow_back_ios, size: 12),
            Text(
              'Inicio',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: _navy,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leadingWidth: 82,
        leading: _botonInicio(context),
        title: const Text(
          'Horarios y Turnos',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 17, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _campoDia(),
              const SizedBox(height: 10),

              _campoHora(),
              const SizedBox(height: 10),

              _campoServicio(),
              const SizedBox(height: 14),

              _botonCalcular(),
              const SizedBox(height: 10),

              _botonRegistrar(),
              const SizedBox(height: 12),

              if (_esDomingo)
                _tarjetaDomingo()
              else if (_mostrarResultado)
                _tarjetaResultado(),

              const SizedBox(height: 12),

              _tarjetaJornada(),
              const SizedBox(height: 12),

              _tarjetaTurnos(),
            ],
          ),
        ),
      ),
    );
  }
}

class _Turno {
  _Turno({
    required this.dia,
    required this.hora,
    required this.servicio,
    required this.entrega,
  });

  final String dia;
  final String hora;
  final String servicio;
  final String entrega;
}
