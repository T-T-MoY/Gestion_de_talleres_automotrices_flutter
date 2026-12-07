import 'package:flutter/material.dart';

import '../models/cita.dart';
import '../models/cliente.dart';
import '../models/servicio.dart';
import '../models/vehiculo.dart';

// PALETA DE COLORES
const Color _apexNavy = Color(0xFF182230);
const Color _apexOrange = Color(0xFFE23B20);
const Color _apexGreen = Color(0xFF15803D);
const Color _fondoSuave = Color(0xFFF4F5F7);
const Color _grisTexto = Color(0xFF68717D);
const Color _grisBorde = Color(0xFFDDE1E6);

// Reglas de horario del taller (las mismas de Horarios y Turnos).
const List<String> _horasSemana = [
  '08:30',
  '10:00',
  '11:30',
  '14:30',
  '16:30',
  '18:00',
];

const List<String> _horasSabado = ['08:30', '10:00', '11:30'];

class CitasTaller extends StatefulWidget {
  const CitasTaller({super.key});

  @override
  State<CitasTaller> createState() => _CitasTallerState();
}

class _CitasTallerState extends State<CitasTaller> {
  final TextEditingController _busquedaController = TextEditingController();
  String _busqueda = '';
  Cita? _citaSeleccionada = Cita.listaRAM.isEmpty ? null : Cita.listaRAM.first;

  Cliente? _clienteSeleccionado;
  Vehiculo? _vehiculoSeleccionado;
  Servicio? _servicioSeleccionado;
  late DateTime _fechaSeleccionada;
  String? _horaSeleccionada;

  @override
  void initState() {
    super.initState();
    _fechaSeleccionada = _proximaFechaHabil(DateTime.now());
    _clienteSeleccionado = Cliente.listaRAM.isEmpty
        ? null
        : Cliente.listaRAM.first;
    _servicioSeleccionado = Servicio.listaRAM.isEmpty
        ? null
        : Servicio.listaRAM.first;

    final vehiculos = _vehiculosDelCliente;
    _vehiculoSeleccionado = vehiculos.isEmpty ? null : vehiculos.first;
  }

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

  List<Vehiculo> get _vehiculosDelCliente {
    final cliente = _clienteSeleccionado;
    if (cliente == null) {
      return [];
    }

    return Vehiculo.listaRAM
        .where((vehiculo) => vehiculo.ciDueno == cliente.ci)
        .toList();
  }

  bool get _esSabado => _fechaSeleccionada.weekday == DateTime.saturday;

  bool get _esDomingo => _fechaSeleccionada.weekday == DateTime.sunday;

  List<String> get _horasBase {
    if (_esDomingo) {
      return [];
    }
    return _esSabado ? _horasSabado : _horasSemana;
  }

  int get _cierreMinutos => _esSabado ? 13 * 60 : 18 * 60 + 30;

  int get _duracionServicio => _servicioSeleccionado?.minutos ?? 0;

  DateTime _proximaFechaHabil(DateTime fecha) {
    var dia = DateTime(fecha.year, fecha.month, fecha.day);
    while (dia.weekday == DateTime.sunday) {
      dia = dia.add(const Duration(days: 1));
    }
    return dia;
  }

  String _formatearFecha(DateTime fecha) {
    final dia = fecha.day.toString().padLeft(2, '0');
    final mes = fecha.month.toString().padLeft(2, '0');
    return '$dia/$mes/${fecha.year}';
  }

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

  int _entregaMinutos(String hora) => _aMinutos(hora) + _duracionServicio;

  bool _respetaCierre(String hora) => _entregaMinutos(hora) <= _cierreMinutos;

  bool _mismoDia(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  bool _horarioOcupado(String hora) {
    return Cita.listaRAM.any(
      (cita) => _mismoDia(cita.fecha, _fechaSeleccionada) && cita.hora == hora,
    );
  }

  bool _horarioDisponible(String hora) {
    return !_esDomingo && _respetaCierre(hora) && !_horarioOcupado(hora);
  }

  Future<void> _elegirFecha() async {
    final hoy = DateTime.now();
    final primerDia = DateTime(hoy.year, hoy.month, hoy.day);
    final fecha = await showDatePicker(
      context: context,
      initialDate: _fechaSeleccionada.isBefore(primerDia)
          ? primerDia
          : _fechaSeleccionada,
      firstDate: primerDia,
      lastDate: primerDia.add(const Duration(days: 30)),
      selectableDayPredicate: (dia) => dia.weekday != DateTime.sunday,
      helpText: 'Seleccionar fecha de la cita',
    );

    if (fecha == null) {
      return;
    }

    setState(() {
      _fechaSeleccionada = fecha;
      _horaSeleccionada = null;
    });
  }

  void _cambiarCliente(Cliente? cliente) {
    if (cliente == null) {
      return;
    }

    setState(() {
      _clienteSeleccionado = cliente;
      final vehiculos = _vehiculosDelCliente;
      _vehiculoSeleccionado = vehiculos.isEmpty ? null : vehiculos.first;
    });
  }

  void _cambiarVehiculo(Vehiculo? vehiculo) {
    setState(() {
      _vehiculoSeleccionado = vehiculo;
    });
  }

  void _cambiarServicio(Servicio? servicio) {
    if (servicio == null) {
      return;
    }

    setState(() {
      _servicioSeleccionado = servicio;
      if (_horaSeleccionada != null &&
          !_horarioDisponible(_horaSeleccionada!)) {
        _horaSeleccionada = null;
      }
    });
  }

  void _registrarCita() {
    final cliente = _clienteSeleccionado;
    final vehiculo = _vehiculoSeleccionado;
    final servicio = _servicioSeleccionado;
    final hora = _horaSeleccionada;

    if (cliente == null || vehiculo == null || servicio == null) {
      _mensaje('Seleccione cliente, vehículo y servicio.', esError: true);
      return;
    }

    if (hora == null) {
      _mensaje('Seleccione un horario disponible.', esError: true);
      return;
    }

    if (_esDomingo) {
      _mensaje('No se permiten citas los domingos.', esError: true);
      return;
    }

    if (!_respetaCierre(hora)) {
      _mensaje('La entrega supera el horario de cierre.', esError: true);
      return;
    }

    if (_horarioOcupado(hora)) {
      setState(() {
        _horaSeleccionada = null;
      });
      _mensaje('Ese horario ya está ocupado.', esError: true);
      return;
    }

    final cita = Cita(
      cliente: cliente.nombre,
      ci: cliente.ci,
      vehiculo: '${vehiculo.marca} ${vehiculo.modelo}',
      placa: vehiculo.placa,
      servicio: servicio.nombre,
      fecha: _fechaSeleccionada,
      hora: hora,
      estado: 'Confirmada',
    );

    Cita.listaRAM.add(cita);
    _busquedaController.clear();
    setState(() {
      _busqueda = '';
      _horaSeleccionada = null;
      _citaSeleccionada = cita;
    });
    _mensaje('Cita registrada correctamente.');
  }

  void _mensaje(String texto, {bool esError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(texto),
        backgroundColor: esError ? _apexOrange : _apexGreen,
      ),
    );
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
            _tarjetaNuevaCita(),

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
                        Navigator.pushNamed(
                          context,
                          '/presupuesto',
                          arguments: seleccionada,
                        );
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
                      'Cotizar orden',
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
  Widget _tarjetaNuevaCita() {
    final vehiculos = _vehiculosDelCliente;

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

          _campoCliente(),

          const SizedBox(height: 10),

          _campoVehiculo(vehiculos),

          const SizedBox(height: 10),

          _campoServicio(),

          const SizedBox(height: 10),

          _campoFecha(),

          const SizedBox(height: 14),

          const Text(
            'Horarios disponibles',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: _grisTexto,
            ),
          ),

          const SizedBox(height: 8),

          if (_esDomingo)
            const Text(
              'El taller no atiende los domingos.',
              style: TextStyle(
                color: _apexOrange,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            )
          else
            _horariosDisponibles(),

          const SizedBox(height: 10),

          Row(
            children: [
              const Icon(Icons.schedule, size: 16, color: _grisTexto),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Entrega estimada: '
                  '${_horaSeleccionada == null ? '--:--' : _aHora(_entregaMinutos(_horaSeleccionada!))}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: _apexNavy,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: _registrarCita,
              style: ElevatedButton.styleFrom(
                backgroundColor: _apexNavy,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(11),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add, size: 19, color: Colors.white),
                  SizedBox(width: 8),
                  Text(
                    'Registrar cita',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // CAMPOS DEL FORMULARIO
  InputDecoration _decoracionCampo(String etiqueta) {
    return InputDecoration(
      labelText: etiqueta,
      labelStyle: const TextStyle(fontSize: 12, color: _grisTexto),
      filled: true,
      fillColor: const Color(0xFFF8F9FB),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(9),
        borderSide: const BorderSide(color: _grisBorde),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(9),
        borderSide: const BorderSide(color: _grisBorde),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(9),
        borderSide: const BorderSide(color: _apexNavy, width: 1.4),
      ),
    );
  }

  Widget _campoCliente() {
    return DropdownButtonFormField<Cliente>(
      initialValue: _clienteSeleccionado,
      isExpanded: true,
      icon: const Icon(Icons.keyboard_arrow_down, color: _grisTexto),
      decoration: _decoracionCampo('Cliente'),
      hint: const Text(
        'Seleccione un cliente',
        style: TextStyle(fontSize: 12, color: _grisTexto),
      ),
      items: Cliente.listaRAM.map((cliente) {
        return DropdownMenuItem<Cliente>(
          value: cliente,
          child: Text(
            '${cliente.nombre} (CI ${cliente.ci})',
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12, color: _apexNavy),
          ),
        );
      }).toList(),
      onChanged: _cambiarCliente,
    );
  }

  Widget _campoVehiculo(List<Vehiculo> vehiculos) {
    return DropdownButtonFormField<Vehiculo>(
      key: ValueKey(_clienteSeleccionado?.ci),
      initialValue: _vehiculoSeleccionado,
      isExpanded: true,
      icon: const Icon(Icons.keyboard_arrow_down, color: _grisTexto),
      decoration: _decoracionCampo('Vehículo'),
      hint: Text(
        vehiculos.isEmpty
            ? 'El cliente no tiene vehículos'
            : 'Seleccione un vehículo',
        style: const TextStyle(fontSize: 12, color: _grisTexto),
      ),
      items: vehiculos.map((vehiculo) {
        return DropdownMenuItem<Vehiculo>(
          value: vehiculo,
          child: Text(
            '${vehiculo.marca} ${vehiculo.modelo} (${vehiculo.placa})',
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12, color: _apexNavy),
          ),
        );
      }).toList(),
      onChanged: vehiculos.isEmpty ? null : _cambiarVehiculo,
    );
  }

  Widget _campoServicio() {
    return DropdownButtonFormField<Servicio>(
      initialValue: _servicioSeleccionado,
      isExpanded: true,
      icon: const Icon(Icons.keyboard_arrow_down, color: _grisTexto),
      decoration: _decoracionCampo('Servicio'),
      hint: const Text(
        'Seleccione un servicio',
        style: TextStyle(fontSize: 12, color: _grisTexto),
      ),
      items: Servicio.listaRAM.map((servicio) {
        return DropdownMenuItem<Servicio>(
          value: servicio,
          child: Text(
            '${servicio.nombre} (${servicio.minutos} min)',
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12, color: _apexNavy),
          ),
        );
      }).toList(),
      onChanged: _cambiarServicio,
    );
  }

  Widget _campoFecha() {
    return InkWell(
      onTap: _elegirFecha,
      borderRadius: BorderRadius.circular(9),
      child: InputDecorator(
        decoration: _decoracionCampo('Fecha de la cita'),
        child: Row(
          children: [
            const Icon(
              Icons.calendar_today_outlined,
              size: 17,
              color: _grisTexto,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                _formatearFecha(_fechaSeleccionada),
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: _apexNavy,
                ),
              ),
            ),
            const Icon(Icons.keyboard_arrow_down, size: 18, color: _grisTexto),
          ],
        ),
      ),
    );
  }

  Widget _horariosDisponibles() {
    if (_horasBase.isEmpty) {
      return const Text(
        'No hay horarios configurados para este día.',
        style: TextStyle(color: _grisTexto, fontSize: 12),
      );
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _horasBase.map((hora) {
        final disponible = _horarioDisponible(hora);
        final seleccionado = _horaSeleccionada == hora;

        return ChoiceChip(
          label: Text(hora),
          selected: seleccionado,
          showCheckmark: false,
          onSelected: disponible
              ? (_) {
                  setState(() {
                    _horaSeleccionada = hora;
                  });
                }
              : null,
          selectedColor: _apexNavy,
          backgroundColor: Colors.white,
          disabledColor: const Color(0xFFF3F4F6),
          side: BorderSide(color: seleccionado ? _apexNavy : _grisBorde),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          labelStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: seleccionado
                ? Colors.white
                : (disponible ? _apexNavy : _grisTexto),
          ),
        );
      }).toList(),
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
