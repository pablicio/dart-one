import 'dart:convert';
import 'dart:io';

import 'dia.dart';

/// Lê o arquivo de registros de um dia, gravado pelos tablets.
Future<Dia> lerDia(String caminho, DateTime data) async {
  final texto = await File(caminho).readAsString();
  final dados = jsonDecode(texto);
  if (dados is! List) {
    throw FormatException('o arquivo não é uma lista', caminho);
  }
  final dia = Dia(data);
  for (final r in dados) {
    if (r is Map<String, Object?>) {
      dia.registrar(r['crianca'], r['bandejas']);
    } else {
      dia.recusados.anotar(r, 'registro sem forma de mapa');
    }
  }
  return dia;
}
