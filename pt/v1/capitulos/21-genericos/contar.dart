enum Turno { manha, tarde }
T? primeiroOuNulo<T>(List<T> lista) => lista.isEmpty ? null : lista.first;
Map<K, int> contar<K>(List<K> itens) {
  final m = <K, int>{};
  for (final i in itens) {
    m.update(i, (n) => n + 1, ifAbsent: () => 1);
  }
  return m;
}
void main() {
  print(contar(['1042', '2077', '1042']));
  print(contar([Turno.manha, Turno.manha, Turno.tarde]));
  print([primeiroOuNulo(<int>[]), primeiroOuNulo([3, 1]), <String>[] is List<Object>]);
}
