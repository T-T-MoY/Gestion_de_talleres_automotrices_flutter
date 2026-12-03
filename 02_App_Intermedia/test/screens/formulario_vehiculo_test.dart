import 'package:app_intermedia/models/vehiculo.dart';
import 'package:app_intermedia/screens/formulario_vehiculo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late List<Vehiculo> vehiculosIniciales;

  setUp(() {
    vehiculosIniciales = List<Vehiculo>.of(Vehiculo.listaRAM);
  });

  tearDown(() {
    Vehiculo.listaRAM
      ..clear()
      ..addAll(vehiculosIniciales);
  });

  Future<void> ingresarTexto(
    WidgetTester tester,
    String campo,
    String texto,
  ) async {
    final finder = find.byKey(ValueKey('vehiculo-$campo'));
    await tester.scrollUntilVisible(
      finder,
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.enterText(finder, texto);
  }

  Future<void> tocarGuardar(WidgetTester tester) async {
    final boton = find.text('Registrar vehículo');
    await tester.scrollUntilVisible(
      boton,
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(boton);
    await tester.pumpAndSettle();
  }

  testWidgets('rechaza una placa que ya está registrada', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: FormularioVehiculo()));

    await ingresarTexto(tester, 'placa', Vehiculo.listaRAM.first.placa);
    await tocarGuardar(tester);

    expect(find.text('Ya existe un vehículo con esta placa'), findsOneWidget);
    expect(Vehiculo.listaRAM, hasLength(vehiculosIniciales.length));
  });

  testWidgets('registra el vehículo con el CI del dueño seleccionado', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: FormularioVehiculo()));

    await ingresarTexto(tester, 'placa', '7000-ABC');
    await ingresarTexto(tester, 'marca', 'Honda');
    await ingresarTexto(tester, 'modelo', 'Civic');
    await ingresarTexto(tester, 'anio', '2022');
    await ingresarTexto(tester, 'kilometraje', '25000');
    await tocarGuardar(tester);

    final registrado = Vehiculo.listaRAM.last;
    expect(registrado.placa, '7000-ABC');
    expect(registrado.marca, 'Honda');
    expect(registrado.modelo, 'Civic');
    expect(registrado.anio, 2022);
    expect(registrado.km, 25000);
    expect(registrado.ciDueno, '8451290');
  });
}
