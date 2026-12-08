import 'package:flutter_test/flutter_test.dart';

import 'ajuda.dart';

void main() {
  testWidgets('a fila segue as diretrizes', (tester) async {
    final semantica = tester.ensureSemantics();
    await abrir(tester);
    await digitar(tester, '1042');
    await expectLater(
      tester,
      meetsGuideline(androidTapTargetGuideline),
    );
    await expectLater(
      tester,
      meetsGuideline(labeledTapTargetGuideline),
    );
    await expectLater(
      tester,
      meetsGuideline(textContrastGuideline),
    );
    semantica.dispose();
  });

  testWidgets('a fila aguenta o texto em dobro', (
    tester,
  ) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(
      tester
          .platformDispatcher
          .clearTextScaleFactorTestValue,
    );
    await abrir(tester);
    await digitar(tester, '1042');
    expect(tester.takeException(), isNull);
  });
}
