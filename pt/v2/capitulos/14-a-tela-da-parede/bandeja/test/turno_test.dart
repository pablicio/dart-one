import 'package:bandeja/turno.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:leste/leste.dart';

Turno novo() =>
    Turno(cantina: 'Leste', dia: Dia(DateTime(2027, 2, 1)));

void main() {
  test('a mesma criança conta uma vez só', () {
    final t = novo();
    expect(
      t.registrar('1042', 1),
      '1042, contada: 1 refeição',
    );
    expect(
      t.registrar('1042', 2),
      '1042 já estava contada: 1 refeição',
    );
    expect(t.dia.refeicoes, 1);
  });

  test('a contagem que não veio não vira zero', () {
    final t = novo();
    expect(
      t.registrar('3150', null),
      '3150, contagem não veio',
    );
    expect(t.dia.refeicoes, 0);
    expect(t.dia.pendentes, ['3150']);
    expect(
      t.registrar('3150', 2),
      '3150 agora está contada: 2 refeições',
    );
    expect(t.dia.pendentes, isEmpty);
  });

  test('avisa quem está ouvindo', () {
    final t = novo();
    var avisos = 0;
    t.addListener(() => avisos++);
    t.registrar('2077', 1);
    t.registrar('2077', 1);
    expect(avisos, 2);
    expect(t.ultima, ('2077', const Contada(1)));
  });
}
