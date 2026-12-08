import 'package:flutter/foundation.dart';
import 'package:leste/leste.dart';

/// O dia de uma cantina, aberto no tablet da fila.
class Turno extends ChangeNotifier {
  Turno({required this.cantina, required this.dia});

  final String cantina;
  final Dia dia;

  /// A última criança registrada, com a contagem dela.
  (String, Contagem)? ultima;

  Contagem? contagemDe(String codigo) {
    for (final (c, contagem) in dia.criancas) {
      if (c == codigo) return contagem;
    }
    return null;
  }

  /// Registra a criança e devolve o aviso da fila.
  String registrar(String codigo, int? bandejas) {
    final antes = contagemDe(codigo);
    dia.registrar(codigo, bandejas);
    final depois = contagemDe(codigo);
    if (depois != null) ultima = (codigo, depois);
    notifyListeners();
    return switch ((antes, depois)) {
      (_, null) => '$codigo foi recusado',
      (null, final d?) => '$codigo, ${frase(d)}',
      (Pendente(), Contada() && final d) =>
        '$codigo agora está ${frase(d)}',
      (Contada() && final a, _) =>
        '$codigo já estava ${frase(a)}',
      (Pendente(), Pendente()) =>
        '$codigo continua sem contagem',
    };
  }
}
