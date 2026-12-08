int somaHonesta(List<int?> contagens) {
  var soma = 0;
  for (final c in contagens) {
    if (c == null) continue;
    soma += c;
  }
  return soma;
}
void main() {
  final c = <int?>[2, null, 0, 1, null];
  final contadas = c.whereType<int>();
  print(contadas.fold<int>(0, (s, x) => s + x));
  print(contadas.length);
  print(c.where((x) => x == null).length);
  print(somaHonesta(c));
}
