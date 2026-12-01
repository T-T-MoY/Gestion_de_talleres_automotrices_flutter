# Apex Auto Care — App Avanzada (`app_avanzada`)

Esqueleto ejecutable de la **App Avanzada** del Proyecto Final de *Programación de
Dispositivos Móviles I* (Grupo 15). Tema: **Gestión de talleres automotrices**, marca
**Apex Auto Care**.

Esta entrega es solo **estructura, navegación y pantallas con texto genérico**: no hay
lógica de negocio ni diseño visual. El estilo es deliberadamente **blanco y negro**
(fondo blanco, texto negro, botones con borde negro), sin íconos, tarjetas, sombras,
animaciones ni barra de navegación inferior. **El diseño y la lógica los completa el
equipo después**, cada integrante en su archivo.

Funciona **sin conexión a internet y sin base de datos**: los datos se guardarán en
listas en memoria (RAM) dentro de `lib/models/`.

## Requisitos

- Flutter estable (probado con Flutter 3.47 / Dart 3.13).
- Un emulador Android o un dispositivo conectado.

## Cómo ejecutarla

```bash
cd 03_App_Avanzada
flutter pub get
flutter run
```

Para revisar el análisis estático:

```bash
flutter analyze
```

## Estructura

```text
03_App_Avanzada/
├── lib/
│   ├── models/
│   │   ├── cita.dart
│   │   ├── repuesto.dart
│   │   └── orden_trabajo.dart
│   ├── screens/
│   │   ├── inicio_avanzada.dart
│   │   ├── citas_taller.dart
│   │   ├── presupuesto_orden.dart
│   │   ├── inventario_repuestos.dart
│   │   ├── simulador_reparacion.dart
│   │   └── reportes_taller.dart
│   └── main.dart
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

## Responsables por archivo

| Archivo | Integrante | Contenido a completar |
| --- | --- | --- |
| `lib/main.dart` | Limbert | Tema blanco y negro, `SinEfectoScroll` y rutas nombradas |
| `lib/models/cita.dart` | Beymar | 3 citas de ejemplo en RAM |
| `lib/models/repuesto.dart` | Damaris | 4 repuestos de ejemplo en RAM |
| `lib/models/orden_trabajo.dart` | Limbert | Datos de la orden y etapas del simulador |
| `lib/screens/inicio_avanzada.dart` | José Favio | 4 KPIs, tarjeta del auto en taller y botones de navegación |
| `lib/screens/citas_taller.dart` | Beymar | Formulario de cita, validación de cupo y lista en RAM |
| `lib/screens/presupuesto_orden.dart` | Richy | Mano de obra + repuestos, descuento y total estimado |
| `lib/screens/inventario_repuestos.dart` | Damaris | Stock con botones - / +, alerta de stock bajo y valorización |
| `lib/screens/simulador_reparacion.dart` | Limbert | Etapas, barra de progreso y botón Avanzar etapa |
| `lib/screens/reportes_taller.dart` | Cristhian | Ingresos, servicio líder y repuesto más usado |
| `lib/screens/modulos_intermedia.dart` | Limbert | Acceso a Catálogo, Clientes y Vehículos de la app intermedia |

## Rutas nombradas

| Ruta | Pantalla |
| --- | --- |
| `/` | `InicioAvanzada` |
| `/citas` | `CitasTaller` |
| `/presupuesto` | `PresupuestoOrden` |
| `/repuestos` | `InventarioRepuestos` |
| `/simulador` | `SimuladorReparacion` |
| `/reportes` | `ReportesTaller` |

## Flujo de navegación

```text
Inicio
 ├── 01 Agenda de Citas → /citas → Cotizar orden → /presupuesto
 │                                              → Aprobar e iniciar reparación → /simulador
 │                                              → Ver reporte de ingresos → /reportes
 ├── 02 Inventario de Repuestos → /repuestos
 ├── 03 Simulador de Reparación → /simulador → /reportes
 └── 04 Reportes y Estadísticas → /reportes
```

Cada pantalla (excepto Inicio) tiene un botón **Volver** (`Navigator.pop`) además del
botón atrás de la `AppBar`. No se usan paquetes externos.
