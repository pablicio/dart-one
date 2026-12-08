import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'ajuda.dart';

void main() {
  testWidgets('a fila', (tester) async {
    final turno = turnoNovo();
    turno.registrar('1042', 1);
    turno.registrar('3150', null);
    await abrir(tester, turno: turno);
    await digitar(tester, '20');
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/fila.png'),
    );
  });

  testWidgets('a parede', (tester) async {
    final turno = turnoNovo();
    for (var i = 0; i < 9; i++) {
      turno.registrar('${1000 + i}', i % 3);
    }
    turno.registrar('3150', null);
    await abrir(tester, turno: turno);
    await tester.tap(find.byTooltip('Tela da parede'));
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/parede.png'),
    );
  });
}
