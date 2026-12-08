final quatroDigitos = RegExp(r'^\d{4}$');

extension CodigoDaLeste on Object {
  String? get comoCodigo {
    final self = this;
    final texto = self is int
        ? self.toString().padLeft(4, '0')
        : '$self'.trim();
    return quatroDigitos.hasMatch(texto) ? texto : null;
  }
}

abstract interface class Fonte {
  String get nome;
  List<(Object, int?)> ler();
}

mixin ComDiario {
  final diario = <String>[];
  void anotar(String texto) => diario.add(texto);
}

abstract class Tablet with ComDiario implements Fonte {
  @override
  final String nome;
  Tablet(this.nome);

  List<(Object, int?)> brutos();

  @override
  List<(Object, int?)> ler() {
    final r = brutos();
    anotar('$nome: ${r.length} registros');
    return r;
  }
}

class TabletAntigo extends Tablet {
  TabletAntigo() : super('tablet antigo');
  @override
  List<(Object, int?)> brutos() => [(1042, 1), (999, 1)];
}

class TabletNovo extends Tablet {
  TabletNovo() : super('tablet novo');
  @override
  List<(Object, int?)> brutos() => [(' 1042', 1), ('3150', null)];
}

class Planilha implements Fonte {
  @override
  String get nome => 'planilha';
  @override
  List<(Object, int?)> ler() => [('2077', 2)];
}

void main() {
  print(1042.comoCodigo);
  print(' 0999 '.comoCodigo);
  print('1O42'.comoCodigo);
  final fontes = <Fonte>[TabletAntigo(), TabletNovo(), Planilha()];
  final dia = <String, int?>{};
  for (final f in fontes) {
    for (final (bruto, b) in f.ler()) {
      final c = bruto.comoCodigo;
      if (c == null) continue;
      dia.update(c, (a) => a ?? b, ifAbsent: () => b);
    }
  }
  print(dia);
  for (final f in fontes) {
    if (f is Tablet) print(f.diario);
  }
  print(fontes.map((f) => f.nome).toList());
}
