# APEX AUTO CARE — Guía de trabajo del Proyecto Final (Grupo 15)

Guía única para avanzar la **App Intermedia** y la **App Avanzada** del Proyecto Final de
*Programación de Dispositivos Móviles I* (II/2026). La App Básica ya está terminada y sirve
como fuente de datos y de reglas de negocio.

| Dato | Valor |
| --- | --- |
| Materia | Programación de Dispositivos Móviles I (II/2026) |
| Docente | Lic. Aruquipa Marcelo |
| Grupo | 15 |
| Tema | Gestión de talleres automotrices |
| Marca | APEX AUTO CARE — Miraflores, La Paz, Bolivia |
| Restricción | Sin internet, sin base de datos y sin servicios externos |
| Integrantes | Cristhian Alexander Soliz Ticona, Richy David Gutiérrez Cari, José Favio Sossa Tintaya, Damaris Cris Cuba Zapata, Beymar Willy Chura Baltazar, Limbert Moises Perez Herrera |

## 1. Resumen y estructura del repositorio

El proyecto son **tres apps del mismo tema**, presentadas como una evolución:

| App | Carpeta real | Tecnología | Alcance | Estado actual |
| --- | --- | --- | --- | --- |
| Básica | `01_App_Basica/` | MIT App Inventor | Consultar servicios, precios y horarios | Terminada (`.aia` + APK de referencia) |
| Intermedia | `02_App_Intermedia/` | Flutter / Dart | Catálogo, cotizador, horarios, clientes y vehículos con datos en RAM | Esqueleto navegable; faltan lógica y datos |
| Avanzada | `03_App_Avanzada/` | Flutter / Dart | Citas, presupuesto, repuestos, simulación y reportes | Esqueleto navegable en blanco y negro; falta todo el diseño y la lógica |

### Árbol real

```text
Gestion_de_talleres_automotrices/
├── 01_App_Basica/
│   ├── ApexAutoCarev09.aia
│   └── ApexAutoCarev09 (1).apk          # referencia local; no va en el ZIP final
├── 02_App_Intermedia/
│   ├── android/
│   ├── web/
│   ├── lib/
│   │   ├── main.dart
│   │   ├── models/
│   │   │   ├── servicio.dart
│   │   │   ├── cliente.dart
│   │   │   └── vehiculo.dart
│   │   └── screens/
│   │       ├── inicio_taller.dart
│   │       ├── catalogo_servicios.dart
│   │       ├── cotizador_servicios.dart
│   │       ├── horarios_atencion.dart
│   │       ├── lista_clientes.dart
│   │       ├── formulario_cliente.dart
│   │       ├── lista_vehiculos.dart
│   │       └── formulario_vehiculo.dart
│   ├── pubspec.yaml
│   ├── pubspec.lock
│   ├── README.md
│   ├── build/                           # generado, no entregar
│   ├── .dart_tool/                      # generado, no entregar
│   └── .idea/                           # generado, no entregar
├── 03_App_Avanzada/
│   ├── android/
│   ├── web/
│   ├── lib/
│   │   ├── main.dart
│   │   ├── models/
│   │   │   ├── cita.dart
│   │   │   ├── repuesto.dart
│   │   │   └── orden_trabajo.dart
│   │   └── screens/
│   │       ├── inicio_avanzada.dart
│   │       ├── citas_taller.dart
│   │       ├── presupuesto_orden.dart
│   │       ├── inventario_repuestos.dart
│   │       ├── simulador_reparacion.dart
│   │       ├── reportes_taller.dart
│   │       └── modulos_intermedia.dart
│   ├── pubspec.yaml
│   ├── pubspec.lock
│   ├── README.md
│   ├── build/                           # generado, no entregar
│   └── .dart_tool/                      # generado, no entregar
├── .gitignore
└── README.md                            # este archivo
```

No hay carpeta `assets/` en ninguna de las dos apps Flutter. Si se agregan imágenes o
fuentes, hay que declararlas en `pubspec.yaml`.

### Cómo ejecutar cada app

**Básica (App Inventor):** para revisar el funcionamiento, instalar el APK en un emulador
o teléfono Android; para editar los bloques, importar `ApexAutoCarev09.aia` en MIT App
Inventor. La app funciona sin internet; App Inventor solo necesita internet para editar y
compilar.

```bash
adb install "01_App_Basica/ApexAutoCarev09 (1).apk"
```

**Intermedia y Avanzada (Flutter):**

```bash
cd 02_App_Intermedia
flutter pub get
flutter run

cd ../03_App_Avanzada
flutter pub get
flutter run
```

Para comprobar que no hay errores de análisis estático, dentro de cada carpeta:

```bash
flutter analyze
```

Versión usada en el repositorio: **Flutter 3.47.9 / Dart 3.13.7**. Si hay varios
dispositivos, usar `flutter devices` y `flutter run -d <id>`.

## 2. Reglas del proyecto

- **Sin internet, sin base de datos y sin servicios externos.** Nada de `http`, Firebase,
  SQLite, `shared_preferences`, APIs ni paquetes que requieran red.
- **Datos en memoria.** Cada modelo expone `static final List<X> listaRAM = []`. Los datos
  se pierden al cerrar la app; eso es aceptable y debe explicarse en el PDF.
- **Sin paquetes externos.** Solo Flutter y Material. `pubspec.yaml` ya está limpio.
- **Evaluación:** Funcionamiento, Código (widgets, eventos, organización) e Interfaz
  (clara, ordenada, fácil de usar).
- **No entregar** `build/`, `.dart_tool/`, `.idea/`, `*.iml`, `local.properties` ni APK.
- Cada app Flutter debe quedar en su carpeta con `lib/`, `assets/` (solo si existe),
  `pubspec.yaml`, `pubspec.lock` y `README.md`.
- El código debe poder ejecutarse **desde el código fuente** en el emulador, no solo desde
  un APK ya compilado.

## 3. App Intermedia (`02_App_Intermedia`)

Nivel esperado: **varias pantallas, navegación, formularios, validaciones y listas**.
No es una app avanzada: **sin animaciones, sin barra de navegación inferior y sin
funciones extra**. Usa la paleta oficial definida en `lib/main.dart` (`#182230` azul
asfalto, `#D9381E` rojo señal, `#15803D` verde OK, `#F7F8FA` fondo).

### 3.1 Archivos, responsables y criterios de terminado

| Archivo | Responsable | Qué implementar | Criterio de terminado |
| --- | --- | --- | --- |
| `lib/models/servicio.dart` y `lib/screens/catalogo_servicios.dart` | Cristhian | Migrar los 6 servicios de `ScreenServicios` a `Servicio.listaRAM`; lista con filtro por nombre o categoría y ficha de detalle con categoría, descripción, tarifa, duración y consejo. | Los 6 servicios se cargan una sola vez; el filtro responde por nombre y categoría; al tocar uno se ven sus 6 datos; volver regresa a la lista. |
| `lib/screens/cotizador_servicios.dart` y `lib/screens/lista_clientes.dart` | Richy | Cotizador con 6 casillas, suma de tarifas y minutos, 10% de descuento con 3 o más trabajos y botón Limpiar. Lista de clientes con `ListView.builder` conectada a `Cliente.listaRAM`, filtro por CI o nombre y botón “+ Registrar Nuevo Cliente”. | Total y minutos cambian al marcar o desmarcar; el descuento aparece desde el tercer trabajo; Limpiar deja todo en cero; la lista muestra los clientes semilla, filtra y el botón abre `/nuevo-cliente`; al volver se refresca. |
| `lib/screens/inicio_taller.dart` | José Favio | Cabecera de marca, 3 tarjetas KPI con `Servicio.listaRAM.length`, `Cliente.listaRAM.length` y `Vehiculo.listaRAM.length`, 5 botones de menú (01 Catálogo, 02 Tarifario y Cotizador, 03 Horarios, 04 Clientes, 05 Vehículos) y tarjeta de horario. | La marca y los 3 KPI se ven sin overflow; los 5 botones abren su ruta; al registrar datos y volver, los KPI muestran las longitudes actualizadas. |
| `lib/models/cliente.dart` y `lib/screens/formulario_cliente.dart` | Damaris | Modelo con lista inicial en RAM. Formulario con `GlobalKey<FormState>` y validaciones: nombre obligatorio, CI numérico de 7 a 8 dígitos y no repetido, celular de 8 dígitos. Al guardar, agregar a la lista y hacer `Navigator.pop`; la lista se refresca con `setState`. | Cada campo inválido muestra su mensaje; un CI repetido se rechaza; al guardar el cliente aparece en `Cliente.listaRAM` y en la lista; el formulario se cierra y los datos siguen hasta cerrar la app. |
| `lib/screens/horarios_atencion.dart` y `lib/screens/lista_vehiculos.dart` | Beymar | Selectores de día, hora de ingreso y servicio; calcular la hora de entrega en minutos; avisar si excede el cierre o si es domingo. Lista de vehículos con filtro por placa y dueño vinculado por CI. | La entrega se calcula bien para cada día y para los límites; el aviso de cierre y el de domingo aparecen; la lista muestra los vehículos semilla, filtra por placa y muestra el nombre del dueño obtenido por CI. |
| `lib/models/vehiculo.dart` y `lib/screens/formulario_vehiculo.dart` | Limbert | Modelo con lista inicial en RAM vinculada por CI. Formulario con selector de dueño tomado de `Cliente.listaRAM` (si no hay clientes, avisar y ofrecer registrar uno), placa obligatoria y no repetida, marca y modelo obligatorios, año válido y kilometraje numérico. Además integra las 8 pantallas, afina la navegación y valida que todo funcione offline. | Sin clientes, el formulario avisa y permite ir a `/nuevo-cliente`; la placa repetida se rechaza; marca, modelo, año y km se validan; el vehículo guardado muestra el dueño correcto; las 8 pantallas navegan y vuelven sin perder datos; `flutter analyze` sin errores. |

Los modelos reales tienen estos campos; no cambiar sus nombres:

| Modelo | Campos |
| --- | --- |
| `Servicio` | `nombre` (String), `categoria` (String), `tarifa` (double), `minutos` (int), `descripcion` (String), `consejo` (String) |
| `Cliente` | `nombre` (String), `ci` (String), `celular` (String) |
| `Vehiculo` | `placa` (String), `marca` (String), `modelo` (String), `anio` (int), `km` (int), `ciDueno` (String) |

### 3.2 Rutas y navegación reales

| Ruta | Pantalla |
| --- | --- |
| `/` | `InicioTaller` |
| `/servicios` | `CatalogoServicios` |
| `/cotizador` | `CotizadorServicios` |
| `/horarios` | `HorariosAtencion` |
| `/clientes` | `ListaClientes` |
| `/nuevo-cliente` | `FormularioCliente` |
| `/vehiculos` | `ListaVehiculos` |
| `/nuevo-vehiculo` | `FormularioVehiculo` |

El punto de entrada es `ApexAutoCareApp` (`lib/main.dart`); `SinEfectoScroll` elimina el
rebote y el indicador de scroll. La paleta y las rutas están en ese mismo archivo.

```text
/ (InicioTaller)
├── 01 Catálogo de Servicios ───────────────→ /servicios
├── 02 Tarifario y Cotizador (10%) ────────→ /cotizador
├── 03 Horarios y Turnos ──────────────────→ /horarios
├── 04 Gestión de Clientes (RAM) ──────────→ /clientes → “+ Registrar Nuevo Cliente” → /nuevo-cliente → pop
└── 05 Vehículos Vinculados (RAM) ─────────→ /vehiculos → “+ Registrar Nuevo Vehículo” → /nuevo-vehiculo → pop
```

Regla de navegación: hacia adelante con `Navigator.pushNamed(context, '/ruta')`; de
regreso con `Navigator.pop(context)` o el botón atrás. Después de guardar en un formulario,
la lista debe refrescarse. Las pantallas actuales son `StatelessWidget`; para refrescar hay
que convertirlas a `StatefulWidget` o usar `pushNamed(...).then((_) => setState(...))`.
No crear rutas nuevas sin avisar: `lib/main.dart` es de José Favio.

### 3.3 Datos y reglas de negocio heredadas de la Básica

**Servicios (copiar exactos):**

| # | Servicio | Categoría | Tarifa | Duración |
| --- | --- | --- | --- | --- |
| 1 | Cambio de aceite y filtro | MANTENIMIENTO PREVENTIVO | Bs. 220 | 45 min |
| 2 | Alineación y balanceo 3D | GEOMETRÍA Y DIRECCIÓN | Bs. 120 | 40 min |
| 3 | Revisión y cambio de frenos | SISTEMA DE FRENOS | Bs. 180 | 60 min |
| 4 | Diagnóstico escáner OBD2 | ELECTRÓNICA Y MOTOR | Bs. 100 | 30 min |
| 5 | Mantenimiento de suspensión | TREN DELANTERO | Bs. 250 | 90 min |
| 6 | Limpieza de inyectores | SISTEMA DE INYECCIÓN | Bs. 150 | 50 min |

**Descripciones y consejos:**

| Servicio | Descripción | Consejo |
| --- | --- | --- |
| Cambio de aceite y filtro | Incluye 4L sintético 10W-40, filtro original y revisión de 15 puntos. | Cambiar cada 5.000 km. |
| Alineación y balanceo 3D | Alineación computarizada de 4 ruedas y balanceo electrónico. | Realizar cada 10.000 km o al cambiar llantas. |
| Revisión y cambio de frenos | Inspección de discos, cambio de pastillas y purga de líquido. | Revisar si escuchas chillidos al frenar. |
| Diagnóstico escáner OBD2 | Lectura de códigos de falla ECU y borrado de testigos. | Hacerlo si se enciende la luz Check Engine. |
| Mantenimiento de suspensión | Revisión de amortiguadores, rótulas, terminales y bujes. | Recomendado tras pasar por caminos irregulares. |
| Limpieza de inyectores | Limpieza por ultrasonido y prueba de caudal en banco. | Realizar cada 20.000 km para ahorrar combustible. |

**Combo:** 3 o más trabajos = **10% de descuento**. Ejemplo:
aceite + frenos + OBD2 = `220 + 180 + 100 = Bs. 500`; `500 − 50 = Bs. 450`; duración
`45 + 60 + 30 = 135 min`.

**Horarios de atención:**

| Día | Atención | Cierre | Nota |
| --- | --- | --- | --- |
| Lunes a viernes | 08:30–12:30 y 14:30–18:30 | 18:30 | Almuerzo 12:30–14:30 |
| Sábado | 08:00–13:00 | 13:00 | Continuo |
| Domingo | Cerrado | — | No hay recepción |

Horas de ingreso ofrecidas: **08:30, 10:00, 11:30, 14:30, 16:30 y 18:00**.
Hora de entrega = hora de ingreso + duración. Ejemplo: lunes a viernes, ingreso 08:30 +
aceite 45 min = **09:15**.

> **Almuerzo:** el código de la Básica no descuenta el receso 12:30–14:30; solo compara
> contra la hora de cierre (18:30 o 13:00). El equipo debe decidir si la Intermedia lo
> descuenta y dejarlo documentado. Recomendación: descontarlo en lunes a viernes para que
> un ingreso a las 11:30 con 90 min no caiga en el almuerzo; si se prefiere no hacerlo,
> escribirlo como simplificación consciente.

**Datos de ejemplo (aún no están cargados en el código; hay que sembrarlos):**

| Cliente | CI | Celular |
| --- | --- | --- |
| Carlos Mamani Quispe | 8451290 | 71548920 |
| Lucía Condori Flores | 9120441 | 76219034 |
| Marco Antonio Pérez | 7045123 | 78945612 |

| Placa | Marca / modelo | Año | Kilometraje | Dueño (CI) |
| --- | --- | --- | --- | --- |
| 4821-KLP | Toyota Corolla | 2021 | Completar al sembrar | Carlos Mamani Quispe (8451290) |
| 5190-TBN | Suzuki Vitara | 2022 | Completar al sembrar | Lucía Condori Flores (9120441) |
| 5934-LPZ | Nissan Versa | 2023 | 28.500 km | Marco Antonio Pérez (7045123) |

### 3.4 Checklist de terminado de la Intermedia

- [ ] `flutter pub get` y `flutter run` funcionan en el emulador desde el código fuente.
- [ ] `flutter analyze` termina con **0 issues**.
- [ ] Los 6 servicios están en `Servicio.listaRAM` con tarifa, duración, descripción y consejo exactos.
- [ ] El catálogo filtra por nombre o categoría y muestra la ficha completa.
- [ ] El cotizador suma tarifas y minutos, aplica 10% desde 3 trabajos y Limpiar reinicia todo.
- [ ] El cálculo de entrega respeta ingreso + duración, cierre de 18:30 / 13:00 y domingo cerrado.
- [ ] La decisión sobre el almuerzo 12:30–14:30 está implementada o documentada.
- [ ] Los 3 clientes de ejemplo se muestran, se filtran por CI o nombre y se pueden registrar nuevos.
- [ ] Las validaciones del cliente se ven en pantalla: nombre, CI de 7–8 dígitos no repetido y celular de 8 dígitos.
- [ ] Los 3 vehículos de ejemplo se muestran, se filtran por placa y muestran su dueño por CI.
- [ ] El formulario de vehículo valida placa única, marca, modelo, año y km; avisa si no hay clientes.
- [ ] Al guardar un cliente o vehículo, la lista se actualiza al volver.
- [ ] La app no tiene animaciones, barra de navegación inferior ni funciones fuera del alcance.
- [ ] No hay internet, base de datos ni paquetes externos.
- [ ] Antes de entregar se eliminaron `build/`, `.dart_tool/`, `.idea/` y `*.iml`.

## 4. App Avanzada (`03_App_Avanzada`)

Nivel esperado: **mayor complejidad, datos en memoria, cálculos, simulaciones y
actualización dinámica de la interfaz**.

### 4.1 Estado actual

- Esqueleto ejecutable, **sin diseño**: fondo blanco, texto negro, `AppBar` blanca sin
  sombra y `OutlinedButton` con borde negro. Sin íconos, tarjetas, sombras, degradados,
  colores, animaciones ni barra inferior.
- Las 6 pantallas originales y `ModulosIntermedia` tienen textos genéricos y botones de
  navegación; las listas RAM están vacías.
- Las rutas están conectadas y el flujo se puede recorrer de inicio a fin.
- **Primera presentación (jueves 3 de diciembre):** solo diseño de pantallas y navegación
  inicial.
- **Defensa final (martes 8 de diciembre):** app **100% funcional**.

### 4.2 Archivos, responsables y criterios de terminado

| Archivo | Responsable | Qué implementar | Criterio de terminado |
| --- | --- | --- | --- |
| `lib/screens/inicio_avanzada.dart` | José Favio | 4 indicadores (citas, autos en taller, alertas de stock, ingresos), tarjeta del auto en taller, botones de navegación y el botón “05 Catálogo • Clientes • Autos (Intermedia)” hacia `/intermedia`. | Los 4 KPI salen de las listas RAM y de la suma de ingresos; la tarjeta muestra el auto u orden en curso; los 5 botones abren su ruta; sin overflow. |
| `lib/models/cita.dart` y `lib/screens/citas_taller.dart` | Beymar | 3 citas de ejemplo; formulario con cliente, vehículo, servicio y hora; validación de cupo reutilizando la lógica de horarios; lista de citas y botón hacia el presupuesto. | Las 3 citas semilla se ven; el formulario valida los 4 campos y el cupo; la cita nueva aparece en la lista; “Cotizar orden” abre `/presupuesto`. |
| `lib/screens/presupuesto_orden.dart` | Richy | Mano de obra (servicios) + repuestos usados, descuento y total. Ejemplo: `400 + 45 + 160 = Bs. 605`; menos 5% de cliente frecuente = **Bs. 575** (redondeado). Botón “Aprobar e iniciar reparación”. | El desglose suma bien; el 5% se aplica solo a cliente frecuente; el total coincide; el botón abre `/simulador`. |
| `lib/models/repuesto.dart` y `lib/screens/inventario_repuestos.dart` | Damaris | 4 repuestos: Pastillas de freno Bs. 160 con stock 2; Filtro de aceite 10W-40 Bs. 45 con stock 14; Bujías Iridium Bs. 190 con stock 8; Aceite sintético 4L Bs. 140 con stock 11. Botones − / + que actualizan el stock; alerta si el stock es 3 o menos; valorización total. | Los 4 repuestos se ven; − y + actualizan sin bajar de 0; la alerta aparece desde stock 3 (las pastillas ya empiezan en 2); la valorización con los datos semilla es **Bs. 4.010**. |
| `lib/models/orden_trabajo.dart`, `lib/screens/simulador_reparacion.dart` y `lib/main.dart` | Limbert | Simulación en 4 etapas: Recepción, Diagnóstico, Trabajo y Control de calidad, con barra de progreso y botón “Avanzar etapa”. Al terminar, descontar repuestos y sumar el ingreso. Conectar todas las rutas y mantener el README de la app. | La barra avanza por las 4 etapas; el botón se deshabilita al terminar; los repuestos se descuentan y el ingreso se suma **una sola vez**; todas las rutas funcionan; README coherente. |
| `lib/screens/reportes_taller.dart` | Cristhian | Ingresos totales, ingresos por tipo de servicio, servicio líder, repuesto más usado y ticket promedio, calculados de los datos en RAM. Referencia: **Bs. 1.995 con 4 órdenes**. | Los cálculos salen de las listas, no de valores fijos; coinciden con los datos; se actualizan después de una simulación; el ticket promedio divide ingresos entre órdenes. |
| `lib/screens/modulos_intermedia.dart` | Limbert | Dejar de ser placeholder y enlazar Catálogo de Servicios, Clientes y Vehículos de la app intermedia dentro de la versión final. | Los 3 accesos abren sus pantallas; los datos de ejemplo son los mismos de la Intermedia; volver regresa a `ModulosIntermedia`. |

**Modelos reales (no cambiar nombres):**

| Modelo | Campos |
| --- | --- |
| `Cita` | `cliente` (String), `placa` (String), `servicio` (String), `hora` (String) |
| `Repuesto` | `nombre` (String), `precio` (double), `stock` (int) |
| `OrdenTrabajo` | `id` (int), `placa` (String), `etapa` (int, 1 a 4), `total` (double) |

**Decisiones que el equipo debe fijar y documentar antes de programar:**

- **Cliente frecuente:** el enunciado no lo define. Propuesta: 3 o más órdenes registradas
  para el mismo cliente; si se usa otra regla, escribirla en el README de la app.
- **Cupo de cita:** definir si es una cita por hora de ingreso o un máximo por franja, y
  validarlo contra los horarios de atención. No dejar dos citas en el mismo cupo.
- **Auto en taller:** orden con `etapa` entre 1 y 3. **Ingreso:** suma de
  `OrdenTrabajo.total`. **Alerta de stock:** repuesto con `stock <= 3`.
- **Redondeo del 5%:** el ejemplo `605 − 30,25 = 574,75` se muestra como **Bs. 575**;
  definir si se redondea al entero o se muestran dos decimales.
- **Reportes y cupo:** `Cita` solo guarda `hora` (no día/fecha) y `OrdenTrabajo` solo
  `id`, `placa`, `etapa` y `total`. Para validar cupo por día, ingresos por tipo de
  servicio y repuesto más usado hay que agregar campos (por ejemplo `dia`, `servicio`,
  `repuestosUsados`) o listas auxiliares, coordinando con los dueños de esos modelos.

### 4.3 Rutas y flujo reales

| Ruta | Pantalla |
| --- | --- |
| `/` | `InicioAvanzada` |
| `/citas` | `CitasTaller` |
| `/presupuesto` | `PresupuestoOrden` |
| `/repuestos` | `InventarioRepuestos` |
| `/simulador` | `SimuladorReparacion` |
| `/reportes` | `ReportesTaller` |
| `/intermedia` | `ModulosIntermedia` |

El punto de entrada es `ApexAutoCareAvanzadaApp` (`lib/main.dart`); el tema blanco y negro
y `SinEfectoScroll` están en ese archivo.

```text
/ (InicioAvanzada)
├── 01 Agenda de Citas ────────────────────→ /citas
│     └── “Cotizar orden” ─────────────────→ /presupuesto
│           └── “Aprobar e iniciar reparación” → /simulador
│                 └── “Ver reporte de ingresos” → /reportes
├── 02 Inventario de Repuestos ────────────→ /repuestos
├── 03 Simulador de Reparación ────────────→ /simulador → /reportes
├── 04 Reportes y Estadísticas ────────────→ /reportes
└── 05 Catálogo • Clientes • Autos (Intermedia) → /intermedia
```

Todas las pantallas tienen “Volver” (`Navigator.pop`) y además el botón atrás de la
`AppBar`. El flujo principal es **Inicio → Citas → Presupuesto → Simulador → Reportes**;
Repuestos, Simulador y Reportes también se abren directo desde Inicio.

### 4.4 Cómo se evoluciona desde la Intermedia

1. **Copiar los modelos** `servicio.dart`, `cliente.dart` y `vehiculo.dart` a
   `03_App_Avanzada/lib/models/`. Copiar, no importar entre carpetas: cada app debe
   compilar sola y el ZIP debe poder abrirse por separado.
2. **Reutilizar los mismos datos semilla:** 6 servicios, 3 clientes y 3 vehículos. Así la
   Avanzada puede agendar una cita para `4821-KLP`, cotizar con las tarifas reales y
   reportar los mismos ingresos.
3. **Convertir `ModulosIntermedia` en un menú** con tres accesos: Catálogo de Servicios,
   Clientes y Vehículos. Reutilizar las pantallas de la Intermedia o hacer versiones de
   solo lectura; lo importante es que el usuario llegue desde la Avanzada.
4. **Reutilizar la lógica de horarios.** La Avanzada no tiene hoy una pantalla de horarios:
   copiar o extraer de `02_App_Intermedia/lib/screens/horarios_atencion.dart` el cálculo de
   entrega, el cierre y el domingo para validar el cupo de las citas.
5. **Conectar los modelos con la lógica nueva:** `Cita` puede tomar `cliente`, `placa`,
   `servicio` y `hora` de las listas; el presupuesto puede sumar tarifas de
   `Servicio.listaRAM` y precios de `Repuesto.listaRAM`; la simulación actualiza
   `Repuesto.stock`, `OrdenTrabajo.etapa` e ingresos.
6. **Mantener la coherencia visual y de datos:** mismos nombres de servicios, mismas
   tarifas, mismos clientes y vehículos en las tres apps. Si se cambia un dato en la
   Básica o en la Intermedia, actualizarlo también en la Avanzada.

### 4.5 Checklist de terminado de la Avanzada

- [ ] `flutter pub get` y `flutter run` funcionan en el emulador desde el código fuente.
- [ ] `flutter analyze` termina con **0 issues**.
- [ ] Inicio muestra 4 KPI correctos: citas, autos en taller, alertas de stock e ingresos.
- [ ] La tarjeta del auto en taller muestra una orden real y se actualiza.
- [ ] Hay 3 citas de ejemplo y el formulario valida cliente, vehículo, servicio, hora y cupo.
- [ ] “Cotizar orden” abre el presupuesto con mano de obra y repuestos.
- [ ] El presupuesto calcula `400 + 45 + 160 = 605`, aplica 5% de cliente frecuente y muestra **575**.
- [ ] “Aprobar e iniciar reparación” abre el simulador.
- [ ] Inventario muestra los 4 repuestos, permite − / + sin stock negativo y alerta con stock ≤ 3.
- [ ] La valorización del inventario con los datos semilla es **Bs. 4.010**.
- [ ] El simulador recorre las 4 etapas con barra de progreso y botón “Avanzar etapa”.
- [ ] Al terminar la simulación se descuentan los repuestos y se suma el ingreso una sola vez.
- [ ] Reportes calcula ingresos totales, por tipo de servicio, servicio líder, repuesto más usado y ticket promedio.
- [ ] Con los datos de referencia, Reportes muestra **Bs. 1.995** con 4 órdenes.
- [ ] Los reportes se actualizan después de una nueva simulación.
- [ ] `/intermedia` abre Catálogo, Clientes y Vehículos con los datos de la Intermedia.
- [ ] La interfaz se actualiza con `setState` donde corresponde.
- [ ] No hay internet, base de datos ni paquetes externos.
- [ ] Se mantiene el estilo acordado; si se cambia el blanco y negro, es una decisión del equipo y se documenta.
- [ ] Antes de entregar se eliminaron `build/`, `.dart_tool/`, `.idea/` y `*.iml`.

## 5. Cronograma

| Fecha | Horario | Integrante | Trabajo |
| --- | --- | --- | --- |
| Martes 1 de diciembre | 14:00–16:00 | Cristhian | Catálogo de servicios y reportes |
| Martes 1 de diciembre | 16:00–18:00 | Richy | Cotizador, lista de clientes y presupuesto |
| Martes 1 de diciembre | 18:00–19:30 | José Favio | Inicio, KPIs y navegación |
| Miércoles 2 de diciembre | 09:30–12:30 | Damaris | Clientes, formulario y repuestos |
| Miércoles 2 de diciembre | 14:00–16:00 | Beymar | Horarios, vehículos y citas |
| Miércoles 2 de diciembre | 18:00–20:00 | Limbert | Integración de la Intermedia |
| Miércoles 2 de diciembre | 20:00–22:00 | Limbert | Avance de la Avanzada |
| Miércoles 2 de diciembre | 20:00 | Todo el equipo | **Intermedia 100% terminada** |
| Miércoles 2 de diciembre | 22:00 | Todo el equipo | **Avance de la Avanzada** |
| Jueves 3 de diciembre | — | 2 estudiantes por app, 30 s cada uno | **Primera presentación (40%)**: video de 3 min = Básica + Intermedia + avance de la Avanzada |
| Martes 8 de diciembre | — | Todo el equipo | **Defensa final presencial (60%)**: cada integrante explica su parte y puede pedírsele modificar código |

El PDF del docente también menciona el **sábado 5 de diciembre**; confirmar con el docente
si ese día hay entrega o asesoría antes de planificar.

## 6. Reglas de trabajo en equipo

- Cada integrante edita **solo sus archivos**. Si hay que tocar `lib/main.dart`, una ruta,
  una clase o un modelo compartido, avisar primero al responsable.
- No cambiar nombres de clases, archivos ni rutas sin comunicarlo; las rutas están en
  `lib/main.dart` y los botones las usan por texto.
- Hacer commits pequeños y descriptivos. Antes de subir: `git pull --rebase` y luego
  `git push`.
- No subir `build/`, `.dart_tool/`, `.idea/`, `*.iml`, `local.properties` ni APK.
- Probar en el emulador antes de cada push: abrir la pantalla propia, usarla, volver y
  revisar que no se rompió la navegación de los demás.
- Mantener la app ejecutable desde el código fuente; no dejar código comentado a medias ni
  imports rotos.
- No agregar paquetes externos. Si de verdad hace falta uno, consultar al equipo y
  verificar que funcione sin internet.
- La interfaz y los mensajes van en español.

## 7. Entregables finales

- [ ] Carpeta en Google Drive con el nombre del proyecto, compartida con el docente.
- [ ] ZIP con `ApexAutoCarev09.aia`, la carpeta `02_App_Intermedia/` y la carpeta
  `03_App_Avanzada/`, sin `build/`, `.dart_tool/`, `.idea/` ni APK.
- [ ] PDF único con carátula (integrantes y enlace a Drive).
- [ ] Por cada app: descripción, diagrama de navegación, capturas, explicación técnica y
  uso de IA.
- [ ] Conclusiones del proyecto.
- [ ] Checklist de cada punto de esta guía revisado antes de subir el ZIP.
- [ ] Cada integrante puede explicar y modificar su código sin ayuda.

## 8. Estado real del código y pendientes de coherencia

- Las carpetas reales usan mayúsculas: `02_App_Intermedia/` y `03_App_Avanzada/`, no
  `02_app_intermedia/` ni `03_app_avanzada/`.
- El `README.md` de `03_App_Avanzada` todavía lista 6 rutas y no incluye `/intermedia`;
  el código sí la tiene. Este README raíz usa la ruta real.
- Las listas `listaRAM` están vacías en ambos proyectos: los servicios, clientes,
  vehículos, citas y repuestos de ejemplo son datos que hay que sembrar.
- `02_App_Intermedia/lib/screens/inicio_taller.dart` ya tiene diseño (marca, 3 KPI, 5
  botones y tarjeta de horario), pero los KPI todavía no se actualizan si no se refresca
  la pantalla. El resto de pantallas de la Intermedia son placeholders.
- La Avanzada es un esqueleto blanco y negro con navegación; `ModulosIntermedia` es un
  placeholder. El `README.md` de la app ya lista la fila de `modulos_intermedia.dart`, pero
  su árbol y su tabla de rutas todavía no incluyen ese archivo ni `/intermedia`.
- Hay carpetas generadas localmente (`build/`, `.dart_tool/`, `.idea/`) que están ignoradas
  por Git; no deben incluirse en el ZIP.
- No existe `assets/` en ninguna app. Si se agrega, declararla en `pubspec.yaml`.
