import 'dart:io';

import 'package:bandeja/guarda.dart';
import 'package:bandeja/turno.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:leste/leste.dart';

void main() {
  late Directory pasta;

  setUp(
    () => pasta = Directory.systemTemp.createTempSync(),
  );
  tearDown(() => pasta.deleteSync(recursive: true));

  test('o dia guardado volta igual', () async {
    final guarda = Guarda(pasta);
    final data = DateTime(2027, 2, 1);
    final turno = Turno(
      cantina: 'Leste',
      dia: Dia(data),
      guarda: guarda,
    );
    turno.registrar('1042', 1);
    turno.registrar('3150', null);
    turno.registrar('0999', 2);
    await turno.gravado;

    final volta = await guarda.lerOuNovo(data);
    expect(volta.criancas, turno.dia.criancas);
    expect(volta.refeicoes, 3);
    expect(volta.pendentes, ['3150']);
  });

  test('um dia sem arquivo começa vazio', () async {
    final dia = await Guarda(pasta)
        .lerOuNovo(DateTime(2027));
    expect(dia.criancas, isEmpty);
  });
}
