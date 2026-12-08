import 'chave.dart';
import 'contagem.dart';
import 'pendencias.dart';

/// As refeições de um dia, uma por criança.
class Dia {
  static const precoEmCentavos = 640;

  final DateTime data;
  final _contagens = <String, Contagem>{};
  final recusados = Pendencias<Object?>();

  Dia(this.data);

  /// Registra o que um tablet mandou. A contagem que veio
  /// nunca é apagada por uma ausência da mesma criança.
  void registrar(Object? codigo, Object? bandejas) {
    final c = chave(codigo);
    if (c == null) {
      recusados.anotar(codigo, 'código fora da forma');
      return;
    }
    final Contagem? nova = switch (bandejas) {
      null => const Pendente(),
      int b when b >= 0 && b <= 3 => Contada(b),
      _ => null,
    };
    if (nova == null) {
      recusados.anotar(codigo, 'bandejas inválidas: $bandejas');
      return;
    }
    _contagens.update(
      c,
      (antes) => antes is Pendente ? nova : antes,
      ifAbsent: () => nova,
    );
  }

  /// As crianças em ordem de código.
  List<(String, Contagem)> get criancas {
    final codigos = _contagens.keys.toList()..sort();
    return [for (final c in codigos) (c, _contagens[c]!)];
  }

  int get refeicoes => _contagens.values
      .whereType<Contada>()
      .fold(0, (soma, c) => soma + c.bandejas);

  List<String> get pendentes => [
        for (final (c, contagem) in criancas)
          if (contagem is Pendente) c,
      ];

  int get valorEmCentavos => refeicoes * precoEmCentavos;
}
