import 'dart:io';

import 'package:leste/leste.dart';
import 'package:test/test.dart';

void main() {
  final hoje = DateTime(2026, 10, 21);

  group('a chave da criança', () {
    test('chave inteira', () {
      final dia = Dia(hoje)..registrar(1042, 1);
      expect(dia.criancas.length, 1);
    });

    test('chave texto', () {
      final dia = Dia(hoje)..registrar('1042', 1);
      expect(dia.criancas.length, 1);
    });

    test('código com espaço é a mesma criança', () {
      final dia = Dia(hoje)
        ..registrar('2077', 1)
        ..registrar(' 2077 ', 1);
      expect(dia.criancas.length, 1);
      expect(dia.recusados.length, 0);
    });

    test('as duas juntas viram uma criança', () {
      final dia = Dia(hoje)
        ..registrar(1042, 1)
        ..registrar('1042', 1);
      expect(dia.criancas.length, 1);
      expect(dia.refeicoes, 1);
    });
  });

  group('a contagem que não veio', () {
    test('não vira zero nem refeição', () {
      final dia = Dia(hoje)..registrar('3150', null);
      expect(dia.refeicoes, 0);
      expect(dia.pendentes, ['3150']);
    });

    test('não apaga a contagem que veio', () {
      final dia = Dia(hoje)
        ..registrar(1042, 1)
        ..registrar('1042', null);
      expect(dia.pendentes, isEmpty);
      expect(dia.refeicoes, 1);
    });
  });

  test('código fora da forma vai para os recusados', () {
    final dia = Dia(hoje)..registrar('1O42', 1);
    expect(dia.criancas, isEmpty);
    expect(dia.recusados.length, 1);
  });

  test('o rodapé bate com as linhas', () {
    final dia = Dia(hoje)
      ..registrar(1042, 1)
      ..registrar(2077, 2)
      ..registrar(3150, null);
    expect(lista(dia), contains('Refeições: 3.'));
  });

  test('bandeja acima de três é recusada', () {
    final dia = Dia(hoje)..registrar(1042, 4);
    expect(dia.recusados.length, 1);
    expect(dia.criancas, isEmpty);
    expect(dia.refeicoes, 0);
  });

  test('arquivo que não é lista é recusado', () async {
    final pasta = await Directory.systemTemp.createTemp();
    final f = File('${pasta.path}/estranho.json');
    await f.writeAsString('{"crianca": 1042}');
    expect(lerDia(f.path, hoje),
        throwsA(isA<FormatException>()));
  });
}
