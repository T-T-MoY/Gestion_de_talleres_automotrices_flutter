import 'package:app_avanzada/screens/citas_taller.dart';
import 'package:app_avanzada/screens/inicio_avanzada.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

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
}
