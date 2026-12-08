typedef Pergunta = bool Function(int bandejas);

Pergunta acimaDe(int limite) => (b) => b > limite;

int Function() contadorDeTurno() {
  var n = 0;
  return () {
    n++;
    return n;
  };
}

String rotulo(String c) => 'criança $c';

void main() {
  final bandejas = {'1042': 1, '2077': 2, '3150': 0, '4001': 3};
  final maisDeUma = acimaDe(1);
  print(bandejas.values.where(maisDeUma).toList());
  print(bandejas.values.where(acimaDe(2)).toList());
  final manha = contadorDeTurno();
  final tarde = contadorDeTurno();
  manha();
  manha();
  print(manha());
  print(tarde());
  print(bandejas.keys.map(rotulo).toList());
  bandejas.keys.take(2).forEach(print);
  print(bandejas.values.any((b) => b == 0));
  print(bandejas.values.every((b) => b >= 0));
  print(bandejas.keys.firstWhere((c) => c.startsWith('2')));
  print(bandejas.keys.firstWhere((c) => c.startsWith('9'),
      orElse: () => 'nenhuma'));
  final regras = <String, Pergunta>{
    'zerada': (b) => b == 0,
    'repetiu': acimaDe(1),
  };
  for (final e in regras.entries) {
    print('${e.key}: ${bandejas.values.where(e.value).length}');
  }
}
