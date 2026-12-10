import 'package:flutter/material.dart';

import '../models/cita.dart';
import '../models/cliente.dart';
import '../models/servicio.dart';
import '../models/vehiculo.dart';
import '../widgets/avisos.dart'; // <-- IMPORT NUEVO

const Color _apexNavy = Color(0xFF182230);
const Color _apexOrange = Color(0xFFE23B20);
const Color _apexGreen = Color(0xFF15803D);
const Color _fondoSuave = Color(0xFFF4F5F7);
const Color _grisTexto = Color(0xFF68717D);
const Color _grisBorde = Color(0xFFDDE1E6);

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
  Cliente? _clienteSeleccionado = Cliente.listaRAM.isEmpty
      ? null
      : Cliente.listaRAM.first;
  Vehiculo? _vehiculoSeleccionado;
  Servicio? _servicioSeleccionado = Servicio.listaRAM.isEmpty
      ? null
      : Servicio.listaRAM.first;
  DateTime _fechaSeleccionada = _fechaInicial();
  String? _horaSeleccionada;

  @override
  void initState() {
    super.initState();
    final vehiculos = _vehiculosDelCliente;
    if (vehiculos.isNotEmpty) {
      _vehiculoSeleccionado = vehiculos.first;
    }
  }

  static DateTime _proximaFechaHabil(DateTime fecha) {
    var dia = DateTime(fecha.year, fecha.month, fecha.day);
    while (dia.weekday == DateTime.sunday) {
      dia = dia.add(const Duration(days: 1));
    }
    return dia;
  }

  static DateTime _fechaInicial() {
    final ahora = DateTime.now();
    var fecha = DateTime(ahora.year, ahora.month, ahora.day);
    final cierre = fecha.weekday == DateTime.saturday ? 13 * 60 : 18 * 60 + 30;
    if (ahora.hour * 60 + ahora.minute >= cierre) {
      fecha = fecha.add(const Duration(days: 1));
    }
    return _proximaFechaHabil(fecha);
  }

  bool get _esSabado => _fechaSeleccionada.weekday == DateTime.saturday;
  bool get _esDomingo => _fechaSeleccionada.weekday == DateTime.sunday;

  List<String> get _horasBase {
    if (_esDomingo) return [];
    return _esSabado ? _horasSabado : _horasSemana;
  }

  int get _cierreMinutos => _esSabado ? 13 * 60 : 18 * 60 + 30;
  int get _duracionServicio => _servicioSeleccionado?.minutos ?? 0;

  List<Vehiculo> get _vehiculosDelCliente {
    final cliente = _clienteSeleccionado;
    if (cliente == null) return [];
    return Vehiculo.listaRAM
        .where((vehiculo) => vehiculo.ciDueno == cliente.ci)
        .toList();
  }

  List<String> get _horariosDisponibles =>
      _horasBase.where(_horarioDisponible).toList();

  List<Cita> get _citasFiltradas {
    final consulta = _busqueda.trim().toLowerCase();
    if (consulta.isEmpty) return Cita.listaRAM;

    return Cita.listaRAM.where((cita) {
      return cita.cliente.toLowerCase().contains(consulta) ||
          cita.vehiculo.toLowerCase().contains(consulta) ||
          cita.placa.toLowerCase().contains(consulta) ||
          cita.servicio.toLowerCase().contains(consulta);
    }).toList();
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

  bool _mismoDia(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  bool _horarioOcupado(String hora) {
    final horaSolicitada = int.tryParse(hora.split(':').first);
    return Cita.listaRAM.any(
      (cita) =>
          _mismoDia(cita.fecha, _fechaSeleccionada) &&
          int.tryParse(cita.hora.split(':').first) == horaSolicitada,
    );
  }

  bool _horarioDisponible(String hora) {
    final ahora = DateTime.now();
    final esHoy = _mismoDia(_fechaSeleccionada, ahora);
    final horaEnMinutos = _aMinutos(hora);
    final ahoraEnMinutos = ahora.hour * 60 + ahora.minute;
    return !_esDomingo &&
        (!esHoy || horaEnMinutos > ahoraEnMinutos) &&
        _entregaMinutos(hora) <= _cierreMinutos &&
        !_horarioOcupado(hora);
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
    if (fecha == null) return;

    setState(() {
      _fechaSeleccionada = fecha;
      _horaSeleccionada = null;
    });
  }

  void _cambiarCliente(Cliente? cliente) {
    if (cliente == null) return;
    setState(() {
      _clienteSeleccionado = cliente;
      final vehiculos = _vehiculosDelCliente;
      _vehiculoSeleccionado = vehiculos.isEmpty ? null : vehiculos.first;
    });
    if (_vehiculosDelCliente.isEmpty) {
      mostrarAviso(
        context,
        '${cliente.nombre} no tiene vehículos. Regístrale uno en el módulo 05.',
        tipo: TipoAviso.info,
      );
    }
  }

  void _cambiarVehiculo(Vehiculo? vehiculo) {
    setState(() => _vehiculoSeleccionado = vehiculo);
  }

  void _cambiarServicio(Servicio? servicio) {
    if (servicio == null) return;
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
      mostrarAviso(context, 'Seleccione cliente, vehículo y servicio.',
          tipo: TipoAviso.alerta);
      return;
    }
    if (hora == null || !_horarioDisponible(hora)) {
      mostrarAviso(context, 'Seleccione un horario disponible.',
          tipo: TipoAviso.alerta);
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
    mostrarAviso(context, 'Cita registrada correctamente.',
        tipo: TipoAviso.exito);
  }

  bool get _puedeRegistrar =>
      _clienteSeleccionado != null &&
      _vehiculoSeleccionado != null &&
      _servicioSeleccionado != null &&
      _horaSeleccionada != null &&
      _horarioDisponible(_horaSeleccionada!);

  @override
  void dispose() {
    _busquedaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final citas = Cita.listaRAM;
    final citasFiltradas = _citasFiltradas;
    final seleccionada = citasFiltradas.contains(_citaSeleccionada)
        ? _citaSeleccionada
        : null;

    return Scaffold(
      backgroundColor: _fondoSuave,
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
            _tarjetaNuevaCita(),
            const SizedBox(height: 16),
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
              ...citasFiltradas.map(
                (cita) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _tarjetaCita(
                    cita,
                    seleccionada: _citaSeleccionada == cita,
                    onTap: () => setState(() => _citaSeleccionada = cita),
                  ),
                ),
              ),
            const SizedBox(height: 8),
            
            // BOTÓN DE COTIZAR CON VALIDACIÓN DE ESTADO Y AVISOS
            Builder(
              builder: (context) {
                final estadoActual = seleccionada?.estado.toLowerCase() ?? '';
                final puedeCotizar = seleccionada != null &&
                    estadoActual != 'completada' &&
                    estadoActual != 'en proceso';

                return SizedBox(
                  width: double.infinity,
                  height: 58,
                  child: ElevatedButton(
                    onPressed: () {
                      if (seleccionada == null) {
                        mostrarAviso(context,
                            'Selecciona primero una cita de la lista.',
                            tipo: TipoAviso.info);
                        return;
                      }
                      if (!puedeCotizar) {
                        mostrarAviso(
                          context,
                          'Esta cita ya está "${seleccionada.estado}" y no puede volver a cotizarse.',
                          tipo: TipoAviso.alerta,
                        );
                        return;
                      }
                      Navigator.pushNamed(
                        context,
                        '/presupuesto',
                        arguments: seleccionada,
                      ).then((_) {
                        if (mounted) setState(() {});
                      });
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
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          seleccionada == null
                              ? 'Selecciona una cita'
                              : !puedeCotizar
                                  ? 'Cita ${seleccionada.estado}'
                                  : 'Cotizar Orden Seleccionada',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        if (puedeCotizar) ...[
                          const SizedBox(width: 8),
                          const Icon(Icons.chevron_right, size: 21),
                        ],
                      ],
                    ),
                  ),
                );
              },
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
      onChanged: (valor) => setState(() => _busqueda = valor),
      decoration: InputDecoration(
        hintText: 'Buscar por cliente, vehículo o placa',
        prefixIcon: const Icon(Icons.search, color: _grisTexto),
        suffixIcon: _busqueda.isEmpty
            ? null
            : IconButton(
                tooltip: 'Limpiar búsqueda',
                onPressed: () {
                  _busquedaController.clear();
                  setState(() => _busqueda = '');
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

  Widget _tarjetaNuevaCita() {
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
          _selector<Cliente>(
            valor: _clienteSeleccionado,
            etiqueta: 'Cliente',
            icono: Icons.person_outline,
            opciones: Cliente.listaRAM,
            texto: (cliente) => cliente.nombre,
            alCambiar: _cambiarCliente,
          ),
          const SizedBox(height: 8),
          _selector<Vehiculo>(
            valor: _vehiculoSeleccionado,
            etiqueta: 'Vehículo',
            icono: Icons.directions_car_outlined,
            opciones: _vehiculosDelCliente,
            texto: (vehiculo) =>
                '${vehiculo.marca} ${vehiculo.modelo} (${vehiculo.placa})',
            alCambiar: _cambiarVehiculo,
          ),
          const SizedBox(height: 8),
          _selector<Servicio>(
            valor: _servicioSeleccionado,
            etiqueta: 'Servicio',
            icono: Icons.build_outlined,
            opciones: Servicio.listaRAM,
            texto: (servicio) => servicio.nombre,
            alCambiar: _cambiarServicio,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _elegirFecha,
                  icon: const Icon(Icons.calendar_today_outlined, size: 17),
                  label: Text(_formatearFecha(_fechaSeleccionada)),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: DropdownButtonFormField<String>(
                  key: ValueKey(
                    '${_fechaSeleccionada.year}-${_fechaSeleccionada.month}-'
                    '${_fechaSeleccionada.day}-${_horaSeleccionada ?? 'none'}',
                  ),
                  initialValue: _horaSeleccionada,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Hora',
                    prefixIcon: Icon(Icons.schedule, size: 18),
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                  ),
                  items: _horariosDisponibles
                      .map(
                        (hora) =>
                            DropdownMenuItem(value: hora, child: Text(hora)),
                      )
                      .toList(),
                  onChanged: _horariosDisponibles.isEmpty
                      ? null
                      : (hora) => setState(() => _horaSeleccionada = hora),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            _esSabado
                ? 'Sábado: 08:30–13:00 • Domingo cerrado'
                : 'Lunes a viernes: 08:30–18:30 • Domingo cerrado',
            style: const TextStyle(color: _grisTexto, fontSize: 11),
          ),
          if (_horaSeleccionada != null) ...[
            const SizedBox(height: 6),
            Text(
              'Entrega estimada: ${_aHora(_entregaMinutos(_horaSeleccionada!))}',
              style: const TextStyle(
                color: _apexGreen,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
          if (_horariosDisponibles.isEmpty) ...[
            const SizedBox(height: 6),
            const Text(
              'No hay horarios disponibles para esta fecha y servicio.',
              style: TextStyle(color: _apexOrange, fontSize: 12),
            ),
          ],
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              onPressed: _puedeRegistrar ? _registrarCita : null,
              icon: const Icon(Icons.add, size: 19),
              label: const Text(
                'Registrar cita',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: _apexNavy,
                disabledBackgroundColor: Colors.grey.shade300,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _selector<T>({
    required T? valor,
    required String etiqueta,
    required IconData icono,
    required List<T> opciones,
    required String Function(T) texto,
    required ValueChanged<T?> alCambiar,
  }) {
    return DropdownButtonFormField<T>(
      key: ValueKey('$etiqueta-${valor?.hashCode ?? 'none'}'),
      initialValue: opciones.contains(valor) ? valor : null,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: etiqueta,
        prefixIcon: Icon(icono, size: 18),
        border: const OutlineInputBorder(),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      ),
      items: opciones
          .map(
            (opcion) => DropdownMenuItem<T>(
              value: opcion,
              child: Text(texto(opcion), overflow: TextOverflow.ellipsis),
            ),
          )
          .toList(),
      onChanged: opciones.isEmpty ? null : alCambiar,
    );
  }

  Widget _tarjetaCita(
    Cita cita, {
    required bool seleccionada,
    required VoidCallback onTap,
  }) {
    final estadoLower = cita.estado.toLowerCase();
    final esCompletada = estadoLower == 'completada';
    final esConfirmada = estadoLower == 'confirmada';
    final esEnProceso = estadoLower == 'en proceso';

    final colorEstado = esCompletada
        ? _apexNavy
        : esConfirmada
            ? _apexGreen
            : esEnProceso
                ? _apexOrange
                : _grisTexto;

    final fondoEstado = esCompletada
        ? const Color(0xFFE0E7FF)
        : esConfirmada
            ? const Color(0xFFDCFCE7)
            : esEnProceso
                ? const Color(0xFFFFEDD5)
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