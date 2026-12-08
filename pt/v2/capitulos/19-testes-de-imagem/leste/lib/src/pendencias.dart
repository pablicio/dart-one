/// Itens recusados, cada um com o motivo.
class Pendencias<T> {
  final _itens = <(T, String)>[];

  void anotar(T item, String motivo) =>
      _itens.add((item, motivo));

  int get length => _itens.length;

  List<String> get linhas => [
        for (final (item, motivo) in _itens) '$item: $motivo',
      ];
}
