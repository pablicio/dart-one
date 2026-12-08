class Pendencias<T> {
  final _itens = <(T, String)>[];
  void anotar(T item, String motivo) => _itens.add((item, motivo));
  int get length => _itens.length;
  List<String> get linhas => [
        for (final (item, motivo) in _itens) '$item: $motivo',
      ];
}

T? primeiroOuNulo<T>(List<T> lista) =>
    lista.isEmpty ? null : lista.first;

T soma<T extends num>(List<T> valores, T zero) {
  var total = zero;
  for (final v in valores) {
    total = (total + v) as T;
  }
  return total;
}

void main() {
  final codigos = Pendencias<String>();
  codigos.anotar('1O42', 'letra no lugar de dígito');
  codigos.anotar('31500', 'cinco dígitos');
  print(codigos.linhas);
  final turnos = Pendencias<int>();
  turnos.anotar(22, 'fora dos turnos');
  print(turnos.linhas);
  print(primeiroOuNulo(<String>[]));
  print(primeiroOuNulo(['1042', '2077']));
  print(soma([1, 2, 3], 0));
  print(soma([0.5, 1.5], 0.0));
  final List<Object> l = <String>['a'];
  print(l is List<String>);
  print(<int>[1] is List<num>);
  final m = <String, List<int>>{'1042': [1, 1]};
  print(m['1042']!.length);
  var x = Pendencias<String>();
  print(x.runtimeType);
}
