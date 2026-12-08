import 'package:bandeja/app.dart';
import 'package:bandeja/turno.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:leste/leste.dart';
import 'package:material_ui/material_ui.dart';

/// Um turno novo, sem pasta de registros.
Turno turnoNovo() =>
    Turno(cantina: 'Leste', dia: Dia(DateTime(2027, 2, 1)));

/// Abre o app num tablet deitado, de 1280 por 800.
Future<Turno> abrir(
  WidgetTester tester, {
  Turno? turno,
}) async {
  tester.view.physicalSize = const Size(1280, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final t = turno ?? turnoNovo();
  await tester.pumpWidget(BandejaApp(turno: t));
  return t;
}

/// Toca os algarismos do código no teclado da fila.
Future<void> digitar(WidgetTester tester, String c) async {
  for (final d in c.split('')) {
    await tester.tap(find.widgetWithText(FilledButton, d));
  }
  await tester.pumpAndSettle();
}
