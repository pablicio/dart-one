typedef Regra = bool Function(String crianca, int bandejas);
typedef Pergunta = bool Function(int bandejas);
Pergunta acimaDe(int limite) => (b) => b > limite;
void main() {
  final bandejas = {'1042': 1, '2077': 2, '3150': 0};
  final regras = <String, Regra>{
    'zerada': (c, b) => b == 0,
    'repetiu': (c, b) => b > 1,
    'começa com 3': (c, b) => c.startsWith('3'),
  };
  for (final r in regras.entries) {
    final quem = bandejas.entries
        .where((e) => r.value(e.key, e.value))
        .map((e) => e.key)
        .toList();
    print('${r.key}: $quem');
  }
  final b = [1, 2, 0, 3];
  print([b.any((x) => x > 2), b.every((x) => x > 0), b.where(acimaDe(0)).length, b.firstWhere((x) => x > 5, orElse: () => -1)]);
}
