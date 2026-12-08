import 'package:bandeja/app.dart';
import 'package:bandeja/turno.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:leste/leste.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('o app abre na cantina do turno', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final turno = Turno(
      cantina: 'Leste',
      dia: Dia(DateTime(2027, 2, 1)),
    );
    await tester.pumpWidget(BandejaApp(turno: turno));
    expect(find.text('Bandeja · Cantina Leste'), findsOne);
  });
}
