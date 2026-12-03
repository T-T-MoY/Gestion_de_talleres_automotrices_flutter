# APEX AUTO CARE — App Intermedia (`app_intermedia`)

Aplicación ejecutable de la **App Intermedia** del Proyecto Final de *Programación de
Dispositivos Móviles I* (Grupo 15). Tema: **Gestión de talleres automotrices**, marca
**APEX AUTO CARE**, Miraflores • La Paz, Bolivia.

La app navega entre todas sus pantallas y contiene el flujo de registro y consulta de
servicios, clientes y vehículos. Los datos viven en listas en memoria (RAM) dentro de
`lib/models/`, por lo que funciona sin conexión a internet y sin base de datos. Los
buscadores se incorporarán en la versión avanzada.

## Requisitos

- Flutter estable (probado con Flutter 3.47 / Dart 3.13).
- Un emulador Android o un dispositivo conectado.

## Cómo ejecutarla

```bash
cd 02_App_Intermedia
flutter pub get
flutter run
```

Para revisar que no haya problemas de análisis estático:

```bash
flutter analyze
```

## Estructura

```text
02_App_Intermedia/
├── lib/
│   ├── models/
│   │   ├── servicio.dart
│   │   ├── cliente.dart
│   │   └── vehiculo.dart
│   ├── screens/
│   │   ├── inicio_taller.dart
│   │   ├── catalogo_servicios.dart
│   │   ├── cotizador_servicios.dart
│   │   ├── horarios_atencion.dart
│   │   ├── lista_clientes.dart
│   │   ├── formulario_cliente.dart
│   │   ├── lista_vehiculos.dart
│   │   └── formulario_vehiculo.dart
│   └── main.dart
├── test/
│   └── screens/
│       └── formulario_vehiculo_test.dart
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

## Responsables por archivo

| Archivo | Integrante | Contenido a completar |
| --- | --- | --- |
| `lib/main.dart` | José Favio | Paleta oficial, tema y rutas nombradas |
| `lib/models/servicio.dart` | Cristhian | 6 servicios de `ScreenServicios` (tarifas, minutos y tips) |
| `lib/models/cliente.dart` | Damaris | Lista inicial de clientes en RAM + agregar |
| `lib/models/vehiculo.dart` | Limbert | Lista inicial de vehículos en RAM vinculada por CI |
| `lib/screens/inicio_taller.dart` | José Favio | Inicio: KPIs, menú principal (5 botones) y botón atrás |
| `lib/screens/catalogo_servicios.dart` | Cristhian | Migración de `ScreenServicios`: lista y ficha técnica |
| `lib/screens/cotizador_servicios.dart` | Richy | Migración de `ScreenPrecios`: checkboxes, combo ≥3 con 10% y Limpiar |
| `lib/screens/horarios_atencion.dart` | Beymar | Migración de `ScreenHorarios`: día, ingreso, servicio y hora de entrega |
| `lib/screens/lista_clientes.dart` | Richy | `ListView.builder` desde `Cliente.listaRAM` |
| `lib/screens/formulario_cliente.dart` | Damaris | `Form` con validaciones y guardado en RAM |
| `lib/screens/lista_vehiculos.dart` | Beymar | `ListView.builder` desde `Vehiculo.listaRAM` |
| `lib/screens/formulario_vehiculo.dart` | Limbert | `Form` validado con Dropdown de dueños en RAM y vínculo por CI |

## Rutas nombradas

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

## Paleta oficial

| Uso | Color | Hex |
| --- | --- | --- |
| Fondo | Scaffold | `#F7F8FA` |
| AppBar y botones oscuros | Asphalt Navy | `#182230` |
| Acento | Signal Red | `#D9381E` |
| Estado correcto | Verde OK | `#15803D` |

> Nota: cada pantalla define sus propios colores y widgets para que los integrantes
> puedan editar su archivo sin conflictos. No se usan paquetes externos.
