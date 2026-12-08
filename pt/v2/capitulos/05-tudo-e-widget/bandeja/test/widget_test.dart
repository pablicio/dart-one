import 'package:bandeja/app.dart';
import 'package:bandeja/exemplo.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('a casa mostra o resumo do dia 21', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      BandejaApp(dia: diaDeExemplo()),
    );
    expect(find.text('Bandeja · Cantina Leste'), findsOne);
    expect(find.text(r'R$ 25,60'), findsOne);
  });
}
