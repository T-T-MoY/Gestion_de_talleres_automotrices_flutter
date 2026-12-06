// PARTE DE: Cristhian 
/// Servicio ofrecido por el taller (catálogo / tarifario).
class Servicio {
  Servicio({
    required this.nombre,
    required this.categoria,
    required this.tarifa,
    required this.minutos,
    required this.descripcion,
    required this.consejo,
  });

  String nombre;
  String categoria;
  double tarifa;
  int minutos;
  String descripcion;
  String consejo;

  /// Lista en memoria (RAM) con los 10 servicios base del taller.
  static final List<Servicio> listaRAM = [
    Servicio(
      nombre: 'Cambio de aceite y filtro',
      categoria: 'Mantenimiento Preventivo',
      tarifa: 220,
      minutos: 45,
      descripcion: 'Incluye 4L sintético 10W-40, filtro original y revisión de niveles.',
      consejo: 'Cambiar cada 5.000 km.',
    ),
    Servicio(
      nombre: 'Alineación y balanceo 3D',
      categoria: 'Geometría y Dirección',
      tarifa: 120,
      minutos: 40,
      descripcion: 'Ajuste computarizado de ángulos de dirección y contrapeso en las 4 ruedas.',
      consejo: 'Realizar cada 10.000 km o al cambiar neumáticos.',
    ),
    Servicio(
      nombre: 'Revisión y cambio de frenos',
      categoria: 'Sistema de Frenos',
      tarifa: 180,
      minutos: 60,
      descripcion: 'Inspección de discos, cambio de pastillas delanteras y purga de líquido.',
      consejo: 'Revisar el espesor de pastillas cada 15.000 km.',
    ),
    Servicio(
      nombre: 'Diagnóstico escáner OBD2',
      categoria: 'Electrónica y Motor',
      tarifa: 100,
      minutos: 30,
      descripcion: 'Lectura completa de códigos de falla, sensores y borrado de testigos.',
      consejo: 'Escanear ante cualquier testigo encendido en el tablero.',
    ),
    Servicio(
      nombre: 'Mantenimiento de suspensión',
      categoria: 'Tren Delantero y Suspensión',
      tarifa: 250,
      minutos: 90,
      descripcion: 'Revisión y ajuste de amortiguadores, rótulas, terminales y bujes.',
      consejo: 'Inspeccionar tras circular frecuentemente por caminos irregulares.',
    ),
    Servicio(
      nombre: 'Limpieza de inyectores',
      categoria: 'Sistema de Inyección',
      tarifa: 150,
      minutos: 50,
      descripcion: 'Limpieza por ultrasonido, prueba de caudal y cambio de microfiltros.',
      consejo: 'Limpiar cada 20.000 km para mantener bajo el consumo de combustible.',
    ),
    Servicio(
      nombre: 'Reemplazo de batería',
      categoria: 'Sistema Eléctrico',
      tarifa: 350,
      minutos: 20,
      descripcion: 'Batería 12V libre de mantenimiento, prueba de alternador y borrado de códigos.',
      consejo: 'Revisar bornes y niveles cada 6 meses.',
    ),
    Servicio(
      nombre: 'Cambio de correa de distribución',
      categoria: 'Motor',
      tarifa: 480,
      minutos: 180,
      descripcion: 'Kit completo: correa, tensor y bomba de agua con calibración de tiempo.',
      consejo: 'Cambiar entre 60.000 y 100.000 km según fabricante.',
    ),
    Servicio(
      nombre: 'Cambio de bujías',
      categoria: 'Sistema de Encendido',
      tarifa: 90,
      minutos: 25,
      descripcion: 'Bujías de iridio, ajuste de gap y prueba de encendido en los 4 cilindros.',
      consejo: 'Sustituir cada 30.000 km para evitar fallos de motor.',
    ),
    Servicio(
      nombre: 'Revisión de aire acondicionado',
      categoria: 'Climatización',
      tarifa: 130,
      minutos: 45,
      descripcion: 'Carga de gas R134a, prueba de fugas y limpieza de filtro de cabina.',
      consejo: 'Revisar antes de la temporada de calor.',
    ),
  ];
}