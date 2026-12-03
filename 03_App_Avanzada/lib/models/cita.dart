// MODELO DE CITA CON CI Y DATOS DE EJEMPLO EN RAM.

class Cita {
  Cita({
    required this.cliente,
    required this.ci,
    required this.vehiculo,
    required this.placa,
    required this.servicio,
    required this.fecha,
    required this.hora,
    required this.estado,
  });

  String cliente;
  String ci;
  String vehiculo;
  String placa;
  String servicio;
  DateTime fecha;
  String hora;
  String estado;

  static final DateTime _hoy = DateTime.now();

  static final DateTime _manana = _hoy.add(const Duration(days: 1));

  static final List<Cita> listaRAM = [
    Cita(
      cliente: 'Juan Pérez',
      ci: '8451290',
      vehiculo: 'Toyota Corolla',
      placa: '4821-KLP',
      servicio: 'Cambio de aceite y filtro',
      fecha: _hoy,
      hora: '08:30',
      estado: 'Confirmada',
    ),
    Cita(
      cliente: 'María López',
      ci: '6984521',
      vehiculo: 'Nissan Sentra',
      placa: '7312-ABC',
      servicio: 'Revisión de frenos',
      fecha: _hoy,
      hora: '11:15',
      estado: 'Confirmada',
    ),
    Cita(
      cliente: 'Carlos Mamani',
      ci: '9125634',
      vehiculo: 'Suzuki Swift',
      placa: '9021-XYZ',
      servicio: 'Diagnóstico electrónico',
      fecha: _manana,
      hora: '15:00',
      estado: 'Pendiente',
    ),
  ];
}
