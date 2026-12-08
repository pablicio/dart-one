final quatroDigitos = RegExp(r'^\d{4}$');

class Refeicao {
  final String crianca;
  final int? bandejas;

  const Refeicao(this.crianca, this.bandejas);

  const Refeicao.pendente(this.crianca) : bandejas = null;

  Refeicao.contada(this.crianca, int this.bandejas)
      : assert(bandejas >= 0, 'bandejas negativas');

  factory Refeicao.doRegistro(Object codigo, Object? b) {
    final texto = codigo is int
        ? codigo.toString().padLeft(4, '0')
        : '$codigo'.trim();
    if (!quatroDigitos.hasMatch(texto)) {
      throw FormatException('código inválido: $codigo');
    }
    return Refeicao(texto, b is int ? b : null);
  }

  Refeicao copyWith({int? bandejas}) =>
      Refeicao(crianca, bandejas ?? this.bandejas);

  @override
  bool operator ==(Object other) =>
      other is Refeicao &&
      other.crianca == crianca &&
      other.bandejas == bandejas;

  @override
  int get hashCode => Object.hash(crianca, bandejas);

  @override
  String toString() => 'Refeicao($crianca, $bandejas)';
}

void main() {
  print(Refeicao.pendente('3150'));
  print(Refeicao.contada('1042', 1));
  print(Refeicao.doRegistro(1042, 1));
  print(Refeicao.doRegistro(' 0999 ', null));
  print(Refeicao.doRegistro(999, 2));
  final a = Refeicao('1042', 1);
  final b = Refeicao.doRegistro(1042, 1);
  print(a == b);
  print({a, b}.length);
  final p = Refeicao.pendente('3150');
  final c = p.copyWith(bandejas: 1);
  print(p);
  print(c);
  const x = Refeicao('1042', 1);
  const y = Refeicao('1042', 1);
  print(identical(x, y));
  print(identical(Refeicao('1042', 1), Refeicao('1042', 1)));
  try {
    Refeicao.doRegistro('1O42', 1);
  } on FormatException catch (e) {
    print(e.message);
  }
  try {
    Refeicao.contada('1042', -1);
  } catch (e) {
    print(e);
  }
}
