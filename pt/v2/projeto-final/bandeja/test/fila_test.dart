import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'ajuda.dart';

void main() {
  testWidgets('as bandejas esperam os quatro algarismos', (
    tester,
  ) async {
    await abrir(tester);
    await digitar(tester, '104');
    final botao = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, '1 bandeja'),
    );
    expect(botao.onPressed, isNull);
  });

  testWidgets('a criança registrada duas vezes conta uma', (
    tester,
  ) async {
    final turno = await abrir(tester);
    for (final b in ['1 bandeja', '2 bandejas']) {
      await digitar(tester, '1042');
      await tester.tap(find.text(b));
      await tester.pumpAndSettle();
    }
    expect(turno.dia.refeicoes, 1);
    expect(
      find.text('1042 já estava contada: 1 refeição'),
      findsOneWidget,
    );
    expect(
      find.text('Última: 1042, contada: 1 refeição'),
      findsOneWidget,
    );
  });

  testWidgets('a pendência se resolve nas pendências', (
    tester,
  ) async {
    final turno = await abrir(tester);
    await digitar(tester, '3150');
    await tester.tap(find.text('Sem contagem'));
    await tester.pumpAndSettle();
    expect(turno.dia.pendentes, ['3150']);

    await tester.tap(find.text('Pendências'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Contar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('2 bandejas').last);
    await tester.pumpAndSettle();
    expect(turno.dia.pendentes, isEmpty);
    expect(turno.dia.refeicoes, 2);
  });
}
