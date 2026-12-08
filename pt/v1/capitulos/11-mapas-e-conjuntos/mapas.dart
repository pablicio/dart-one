void main() {
  final bandejas = {'1042': 1, '2077': 1};
  print(bandejas['1042']);
  print(bandejas['9999']);
  bandejas['3150'] = 0;
  bandejas['1042'] = 2;
  print(bandejas);
  print(bandejas.length);
  print(bandejas.containsKey('3150'));
  print(bandejas.containsValue(2));
  bandejas.putIfAbsent('1042', () => 9);
  bandejas.putIfAbsent('4001', () => 1);
  print(bandejas);
  bandejas.update('2077', (b) => b + 1);
  bandejas.update('5005', (b) => b + 1, ifAbsent: () => 1);
  print(bandejas);
  bandejas.remove('5005');
  print(bandejas.keys);
  print(bandejas.values);
  for (final e in bandejas.entries) {
    print('${e.key} -> ${e.value}');
  }
  final contagem = <String, int>{};
  for (final c in ['1042', '2077', '1042', '1042']) {
    contagem.update(c, (n) => n + 1, ifAbsent: () => 1);
  }
  print(contagem);
  final vazio = {};
  print(vazio.runtimeType);
  final conjunto = <String>{};
  print(conjunto.runtimeType);
  final vistos = {'1042', '2077'};
  print(vistos.add('3150'));
  print(vistos.add('1042'));
  print(vistos);
  print(vistos.contains('2077'));
  final manha = {'1042', '2077'};
  final tarde = {'2077', '3150'};
  print(manha.union(tarde));
  print(manha.intersection(tarde));
  print(manha.difference(tarde));
  print(['1042', '2077', '1042'].toSet());
  print(['1042', '2077', '1042'].toSet().length);
  try {
    final m = {'a': 1};
    print(m['b']! + 1);
  } catch (e) {
    print(e.runtimeType);
  }
}
