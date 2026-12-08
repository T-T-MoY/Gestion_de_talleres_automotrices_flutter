import 'package:flutter/material.dart';

import 'models/cita.dart';
import 'screens/citas_taller.dart';
import 'screens/inicio_avanzada.dart';
import 'screens/inventario_repuestos.dart';
import 'screens/modulos_intermedia.dart';
import 'screens/presupuesto_orden.dart';
import 'screens/reportes_taller.dart';
import 'screens/simulador_reparacion.dart';

const Color _apexNavy = Color(0xFF182230);
const Color _apexRed = Color(0xFFD9381E);
const Color _apexGreen = Color(0xFF15803D);
const Color _apexBackground = Color(0xFFF7F8FA);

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
        scaffoldBackgroundColor: _apexBackground,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _apexNavy,
          primary: _apexNavy,
          secondary: _apexRed,
          tertiary: _apexGreen,
          onPrimary: Colors.white,
          onSecondary: Colors.white,
          surface: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: _apexNavy,
          foregroundColor: Colors.white,
          surfaceTintColor: _apexNavy,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: _apexRed,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: _apexNavy,
            backgroundColor: Colors.white,
            side: const BorderSide(color: _apexNavy),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      routes: {
        '/': (context) => const InicioAvanzada(),
        '/citas': (context) => const CitasTaller(),
        '/presupuesto': (context) {
          final cita = ModalRoute.of(context)?.settings.arguments;
          return PresupuestoOrden(cita: cita is Cita ? cita : null);
        },
        '/repuestos': (context) => const InventarioRepuestos(),
        '/simulador': (context) => const SimuladorReparacion(),
        '/reportes': (context) => const ReportesTaller(),
        '/intermedia': (context) => const ModulosIntermedia(),
      },
    );
  }
}
