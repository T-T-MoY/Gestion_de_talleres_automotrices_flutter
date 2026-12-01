// PARTE DE: Limbert — TODO: mantener el esqueleto de rutas y el tema en blanco y negro.
// Esqueleto inicial con rutas (PARTE DE: Limbert).

import 'package:flutter/material.dart';

import 'screens/citas_taller.dart';
import 'screens/inicio_avanzada.dart';
import 'screens/inventario_repuestos.dart';
import 'screens/modulos_intermedia.dart';
import 'screens/presupuesto_orden.dart';
import 'screens/reportes_taller.dart';
import 'screens/simulador_reparacion.dart';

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
  runApp(const ApexAutoCareAvanzadaApp());
}

class ApexAutoCareAvanzadaApp extends StatelessWidget {
  const ApexAutoCareAvanzadaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Apex Auto Care - Avanzada',
      initialRoute: '/',
      scrollBehavior: const SinEfectoScroll(),
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: const ColorScheme.light(
          primary: Colors.black,
          onPrimary: Colors.white,
          secondary: Colors.black,
          onSecondary: Colors.white,
          surface: Colors.white,
          onSurface: Colors.black,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          surfaceTintColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: Colors.black),
          titleTextStyle: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.black,
            backgroundColor: Colors.white,
            side: const BorderSide(color: Colors.black),
            shape: const RoundedRectangleBorder(),
          ),
        ),
      ),
      routes: {
        '/': (context) => const InicioAvanzada(),
        '/citas': (context) => const CitasTaller(),
        '/presupuesto': (context) => const PresupuestoOrden(),
        '/repuestos': (context) => const InventarioRepuestos(),
        '/simulador': (context) => const SimuladorReparacion(),
        '/reportes': (context) => const ReportesTaller(),
        '/intermedia': (context) => const ModulosIntermedia(),
      },
    );
  }
}
