import 'package:app_avanzada/screens/citas_taller.dart';
import 'package:app_avanzada/screens/inicio_avanzada.dart';
import 'package:app_avanzada/screens/presupuesto_orden.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:app_avanzada/models/cita.dart';

void main() {
  testWidgets('el inicio muestra el panel del taller', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: InicioAvanzada()));
    await tester.pumpAndSettle();
    expect(find.text('CONTROL DEL TALLER'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Agenda de Citas'),
      200,
      scrollable: find.byType(Scrollable).first,
    );

    expect(find.text('Agenda de Citas'), findsOneWidget);
    expect(find.textContaining('RAM'), findsNothing);
    expect(find.textContaining('Pantalla:'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('el buscador filtra las citas por placa', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: CitasTaller()));

    final buscador = find.byType(TextField);
    await tester.ensureVisible(buscador);
    await tester.enterText(buscador, '7312-ABC');
    await tester.pumpAndSettle();

    expect(find.text('11:15 • Nissan Sentra (7312-ABC)'), findsOneWidget);
    expect(find.text('15:00 • Suzuki Swift (9021-XYZ)'), findsNothing);
    expect(find.text('(1)'), findsOneWidget);
    expect(find.textContaining('RAM'), findsNothing);
  });

  testWidgets('envía la cita seleccionada al presupuesto', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: const CitasTaller(),
        routes: {
          '/presupuesto': (context) {
            final argumento = ModalRoute.of(context)?.settings.arguments;
            return PresupuestoOrden(cita: argumento is Cita ? argumento : null);
          },
        },
      ),
    );

    await tester.drag(find.byType(ListView).first, const Offset(0, -400));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cotizar Orden Seleccionada'));
    await tester.pumpAndSettle();

    expect(find.text('CITA • Juan Pérez'), findsOneWidget);
    expect(find.text('Toyota Corolla (4821-KLP)'), findsOneWidget);
  });

  testWidgets('registra una cita con vehículo y horario disponibles', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: CitasTaller()));

    final selectorVehiculo = find.byWidgetPredicate(
      (widget) =>
          widget is DropdownButtonFormField &&
          widget.decoration.labelText == 'Vehículo',
    );
    final selectorHora = find.byWidgetPredicate(
      (widget) =>
          widget is DropdownButtonFormField &&
          widget.decoration.labelText == 'Hora',
    );
    await tester.tap(selectorVehiculo);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Toyota Corolla (4821-KLP)').last);
    await tester.pumpAndSettle();

    final horarioDropdown = tester.widget<DropdownButton<String>>(
      find.byWidgetPredicate((widget) => widget is DropdownButton<String>),
    );
    final horaDisponible = horarioDropdown.items!.first.value!;
    await tester.tap(selectorHora);
    await tester.pumpAndSettle();
    await tester.tap(find.text(horaDisponible).last);
    await tester.pumpAndSettle();

    final totalInicial = Cita.listaRAM.length;
    final botonRegistrar = find.widgetWithText(
      ElevatedButton,
      'Registrar cita',
    );
    expect(tester.widget<ElevatedButton>(botonRegistrar).onPressed, isNotNull);
    await tester.ensureVisible(find.text('Registrar cita'));
    await tester.tap(botonRegistrar);
    await tester.pumpAndSettle();

    expect(Cita.listaRAM, hasLength(totalInicial + 1));
    final registrada = Cita.listaRAM.last;
    expect(registrada.cliente, 'Carlos Mamani Quispe');
    expect(registrada.placa, '4821-KLP');
    expect(registrada.hora, horaDisponible);

    await tester.drag(find.byType(ListView).first, const Offset(0, 400));
    await tester.pumpAndSettle();
    await tester.ensureVisible(selectorHora);
    await tester.tap(selectorHora);
    await tester.pumpAndSettle();
    expect(find.text(horaDisponible), findsNothing);
    Cita.listaRAM.remove(registrada);
  });

  testWidgets('calcula el presupuesto inicial en Bs. 575', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: PresupuestoOrden()));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Total estimado'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Bs. 605.00'), findsOneWidget);
    expect(find.text('Bs. 575.00'), findsOneWidget);
  });
}
