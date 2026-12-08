final quatroDigitos = RegExp(r'^\d{4}$');

String? chave(Object bruto) {
  String texto;
  if (bruto is int) {
    texto = bruto.toString().padLeft(4, '0');
  } else if (bruto is String) {
    texto = bruto.trim();
  } else {
    return null;
  }
  return quatroDigitos.hasMatch(texto) ? texto : null;
}

void main() {
  final registros = <Object>[
    1042, '1042', ' 2077', 999, '1O42', 3150,
  ];
  final contagem = <String, int>{};
  final pendentes = <Object>[];
  for (final r in registros) {
    final c = chave(r);
    if (c == null) {
      pendentes.add(r);
      continue;
    }
    contagem[c] = 1;
  }
  print(contagem);
  print(contagem.length);
  print(pendentes);
  print([chave(1042), chave(42), chave('  3150'), chave('31 50'), chave(true)]);
}
