import 'package:flutter/foundation.dart';
import 'package:leste/leste.dart';

import 'guarda.dart';

/// O dia de uma cantina, aberto no tablet da fila.
class Turno extends ChangeNotifier {
  Turno({
    required this.cantina,
    required this.dia,
    this.guarda,
  });

  final String cantina;
  final Dia dia;
  final Guarda? guarda;

  /// A última criança registrada, com a contagem dela.
  (String, Contagem)? ultima;

  Future<void> _gravando = Future.value();

  /// Abre o dia guardado, ou um dia novo.
  static Future<Turno> abrir({
    required String cantina,
    required DateTime data,
    required Guarda guarda,
  }) async {
    final dia = await guarda.lerOuNovo(data);
    return Turno(
      cantina: cantina,
      dia: dia,
      guarda: guarda,
    );
  }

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
    _guardar();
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

  void _guardar() {
    final g = guarda;
    if (g == null) return;
    _gravando = _gravando.then((_) => g.salvar(dia));
  }

  /// Espera a última gravação terminar.
  Future<void> get gravado => _gravando;
}
