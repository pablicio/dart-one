import 'package:flutter_test/flutter_test.dart';
import 'package:leste/leste.dart';

void main() {
  test(
    'o arquivo do dia 21 conta como no volume 1',
    () async {
      final dia = await lerDia(
        '../leste/registros/2026-10-21.json',
        DateTime(2026, 10, 21),
      );
      expect(dia.criancas.length, 5);
      expect(dia.refeicoes, 4);
      expect(dia.pendentes, ['3150']);
      expect(dia.recusados.length, 1);
      expect(reais(dia.valorEmCentavos), r'R$ 25,60');
    },
  );
}
