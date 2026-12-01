// PARTE DE: José Favio — TODO: mantener el esqueleto de rutas y la paleta oficial del equipo.
// Esqueleto inicial con paleta oficial y rutas.

import 'package:flutter/material.dart';

import 'screens/catalogo_servicios.dart';
import 'screens/cotizador_servicios.dart';
import 'screens/formulario_cliente.dart';
import 'screens/formulario_vehiculo.dart';
import 'screens/horarios_atencion.dart';
import 'screens/inicio_taller.dart';
import 'screens/lista_clientes.dart';
import 'screens/lista_vehiculos.dart';

// Paleta oficial APEX AUTO CARE.
const Color apexNavy = Color(0xFF182230); // Asphalt Navy
const Color apexRed = Color(0xFFD9381E); // Signal Red
const Color apexGreen = Color(0xFF15803D); // Verde OK
const Color apexBackground = Color(0xFFF7F8FA); // Scaffold

/// Sin indicador de estirado/brillo y sin rebote elástico al llegar al final.
class SinEfectoScroll extends MaterialScrollBehavior {
  const SinEfectoScroll();

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return child;
  }

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const ClampingScrollPhysics();
  }
}

void main() {
  runApp(const ApexAutoCareApp());
}

class ApexAutoCareApp extends StatelessWidget {
  const ApexAutoCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Apex Auto Care',
      initialRoute: '/',
      scrollBehavior: const SinEfectoScroll(),
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: apexBackground,
        colorScheme: ColorScheme.fromSeed(
          seedColor: apexNavy,
          primary: apexNavy,
          secondary: apexRed,
          tertiary: apexGreen,
          surface: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: apexNavy,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.1,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: apexNavy,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
      ),
      routes: {
        '/': (context) => const InicioTaller(),
        '/servicios': (context) => const CatalogoServicios(),
        '/cotizador': (context) => const CotizadorServicios(),
        '/horarios': (context) => const HorariosAtencion(),
        '/clientes': (context) => const ListaClientes(),
        '/nuevo-cliente': (context) => const FormularioCliente(),
        '/vehiculos': (context) => const ListaVehiculos(),
        '/nuevo-vehiculo': (context) => const FormularioVehiculo(),
      },
    );
  }
}
