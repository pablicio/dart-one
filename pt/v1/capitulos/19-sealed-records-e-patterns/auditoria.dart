sealed class Contagem {}
class Contada extends Contagem { final int bandejas; Contada(this.bandejas); }
class Pendente extends Contagem {}
({int refeicoes, int pendentes, int conferir})
    auditoria(List<Contagem> cs) {
  var r = 0, p = 0, x = 0;
  for (final c in cs) {
    switch (c) {
      case Contada(:final bandejas) when bandejas > 3:
        r += bandejas;
        x++;
      case Contada(:final bandejas):
        r += bandejas;
      case Pendente():
        p++;
    }
  }
  return (refeicoes: r, pendentes: p, conferir: x);
}
void main() {
  print(auditoria([Contada(1), Contada(0), Pendente(), Contada(5), Contada(2)]));
}
