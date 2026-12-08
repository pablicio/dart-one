import 'package:bandeja/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('o app abre com o nome da cantina', (
    tester,
  ) async {
    await tester.pumpWidget(const BandejaApp());
    expect(
      find.text('Bandeja, cantina Leste'),
      findsOneWidget,
    );
  });
}
