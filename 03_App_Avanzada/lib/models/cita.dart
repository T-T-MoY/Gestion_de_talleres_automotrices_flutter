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
      cliente: 'Carlos Mamani Quispe',
      ci: '8451290',
      vehiculo: 'Toyota Corolla',
      placa: '4821-KLP',
      servicio: 'Cambio de aceite y filtro',
      fecha: _hoy,
      hora: '08:30',
      estado: 'Completada',
    ),
    Cita(
      cliente: 'Lucía Condori Flores',
      ci: '9120441',
      vehiculo: 'Suzuki Vitara',
      placa: '5190-TBN',
      servicio: 'Revisión y cambio de frenos',
      fecha: _hoy,
      hora: '10:00',
      estado: 'En proceso',
    ),
    Cita(
      cliente: 'Marco Antonio Pérez',
      ci: '7045123',
      vehiculo: 'Nissan Versa',
      placa: '5934-LPZ',
      servicio: 'Diagnóstico escáner OBD2',
      fecha: _manana,
      hora: '14:30',
      estado: 'Confirmada',
    ),
  ];
}