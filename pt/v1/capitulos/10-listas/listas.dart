void main() {
  final fila = ['2077', '1042', '3150'];
  print(fila.length);
  print(fila[0]);
  print(fila.first);
  print(fila.last);
  print(fila.isEmpty);
  fila.add('4001');
  fila.insert(0, '0999');
  print(fila);
  fila.remove('0999');
  print(fila.indexOf('3150'));
  print(fila.contains('1042'));
  print(fila.indexOf('9999'));
  fila.sort();
  print(fila);
  print(fila.reversed.toList());
  print(fila.sublist(1, 3));
  final manha = ['1042', '2077'];
  final tarde = ['3150'];
  final dia = [...manha, ...tarde, '4001'];
  print(dia);
  final comVisitante = [...dia, if (dia.length > 3) '9000'];
  print(comVisitante);
  final ordenada = [...fila]..sort((a, b) => b.compareTo(a));
  print(ordenada);
  print(fila);
  final zeros = List.filled(3, 0);
  print(zeros);
  final pares = List.generate(4, (i) => i * 2);
  print(pares);
  final bandejas = [1, 0, 2, 1];
  bandejas.removeWhere((b) => b == 0);
  print(bandejas);
  final fixa = List<int>.unmodifiable([1, 2]);
  try { fixa.add(3); } catch (e) { print(e); }
  final numeros = [10, 2, 33];
  numeros.sort();
  print(numeros);
  final textos = ['10', '2', '33'];
  textos.sort();
  print(textos);
  for (var i = 0; i < fila.length; i++) {
    print('$i: ${fila[i]}');
  }
}
