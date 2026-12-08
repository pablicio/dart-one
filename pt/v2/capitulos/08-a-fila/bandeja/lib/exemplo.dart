import 'package:leste/leste.dart';

/// Os registros do dia 21 de outubro, como no volume 1.
const registros = <(Object?, Object?)>[
  (1042, 1),
  ('1042', null),
  (' 2077', 1),
  ('3150', null),
  (999, 2),
  (4001, 0),
  ('1O42', 1),
];

/// O dia 21, contado pela leste.
Dia diaDeExemplo() {
  final dia = Dia(DateTime(2026, 10, 21));
  for (final (codigo, bandejas) in registros) {
    dia.registrar(codigo, bandejas);
  }
  return dia;
}
