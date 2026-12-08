import 'dart:convert';
import 'dart:io';

import 'package:leste/leste.dart';
import 'package:path_provider/path_provider.dart';

/// Guarda os registros de cada dia numa pasta do app.
class Guarda {
  Guarda(this.pasta);

  final Directory pasta;

  /// A pasta de registros, dentro da pasta de dados do app.
  static Future<Guarda> abrir() async {
    final base = await getApplicationSupportDirectory();
    final pasta = Directory('${base.path}/registros');
    await pasta.create(recursive: true);
    return Guarda(pasta);
  }

  File arquivo(DateTime data) {
    final nome = data.toIso8601String().substring(0, 10);
    return File('${pasta.path}/$nome.json');
  }

  /// Lê o dia com a leitura da leste, ou começa um novo.
  Future<Dia> lerOuNovo(DateTime data) async {
    final f = arquivo(data);
    if (!await f.exists()) return Dia(data);
    return lerDia(f.path, data);
  }

  /// Grava o dia no formato que os tablets já usavam.
  Future<void> salvar(Dia dia) async {
    final registros = [
      for (final (codigo, contagem) in dia.criancas)
        {
          'crianca': codigo,
          'bandejas': switch (contagem) {
            Contada(:final bandejas) => bandejas,
            Pendente() => null,
          },
        },
    ];
    final f = arquivo(dia.data);
    final rascunho = File('${f.path}.tmp');
    await rascunho.writeAsString(jsonEncode(registros));
    await rascunho.rename(f.path);
  }
}
