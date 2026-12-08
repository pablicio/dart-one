sealed class Contagem {}

class Contada extends Contagem {
  final int bandejas;
  Contada(this.bandejas);
}

class Pendente extends Contagem {}

String frase(Contagem c) => switch (c) {
      Contada(bandejas: 0) => 'contada: nenhuma bandeja',
      Contada(bandejas: 1) => 'contada: 1 refeição',
      Contada(:final bandejas) when bandejas > 3 =>
        'contada: $bandejas (conferir)',
      Contada(:final bandejas) => 'contada: $bandejas refeições',
      Pendente() => 'contagem não veio',
    };

({int refeicoes, int pendentes}) resumo(List<Contagem> cs) {
  var r = 0;
  var p = 0;
  for (final c in cs) {
    switch (c) {
      case Contada(:final bandejas):
        r += bandejas;
      case Pendente():
        p++;
    }
  }
  return (refeicoes: r, pendentes: p);
}

void main() {
  final dia = [Contada(1), Contada(0), Pendente(), Contada(5), Contada(2)];
  for (final c in dia) {
    print(frase(c));
  }
  final r = resumo(dia);
  print(r);
  print(r.refeicoes);
  final (:refeicoes, :pendentes) = resumo(dia);
  print('$refeicoes / $pendentes');
  final c = dia[3];
  if (c case Contada(:final bandejas) when bandejas > 1) {
    print('repetiu: $bandejas');
  }
  final par = ('1042', 1);
  print(par.$1);
  final registros = [('1042', 1), ('3150', 0)];
  for (final (crianca, bandejas) in registros) {
    print('$crianca -> $bandejas');
  }
  print(('1042', 1) == ('1042', 1));
  final pos = switch (('1042', 2)) {
    (_, 0) => 'zerada',
    (final cod, final b) when b > 1 => '$cod repetiu',
    _ => 'normal',
  };
  print(pos);
}
