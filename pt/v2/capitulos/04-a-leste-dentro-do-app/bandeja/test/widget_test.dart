import 'package:bandeja/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:leste/leste.dart';

void main() {
  testWidgets('o app mostra a lista das 11h', (
    tester,
  ) async {
    final dia = Dia(DateTime(2026, 10, 21));
    dia.registrar(1042, 1);
    dia.registrar('1042', null);
    await tester.pumpWidget(BandejaApp(dia: dia));
    expect(
      find.textContaining('Refeições: 1.'),
      findsOneWidget,
    );
  });
}
