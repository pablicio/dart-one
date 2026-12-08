import 'dart:async';
import 'dart:convert';
import 'dart:io';

class ArquivoEstragado implements Exception {
  final String caminho;
  final String motivo;
  ArquivoEstragado(this.caminho, this.motivo);
  @override
  String toString() => 'ArquivoEstragado($caminho): $motivo';
}

List<Object?> ler(String texto, String caminho) {
  try {
    final d = jsonDecode(texto);
    if (d is! List) throw ArquivoEstragado(caminho, 'não é lista');
    return d;
  } on FormatException catch (e) {
    throw ArquivoEstragado(caminho, e.message);
  }
}

Future<List<String>> lerCriancas(String caminho) async {
  await Future.delayed(Duration(milliseconds: 100));
  return File(caminho).readAsLines();
}

Stream<String> tablet(List<String> codigos) async* {
  for (final c in codigos) {
    await Future.delayed(Duration(milliseconds: 10));
    yield c;
  }
}

Future<void> main() async {
  print(ler('[1, 2]', 'a.json'));
  try {
    ler('[1,', 'b.json');
  } on ArquivoEstragado catch (e) {
    print(e);
  } finally {
    print('finally roda sempre');
  }
  try {
    ler('{"a": 1}', 'c.json');
  } catch (e, pilha) {
    print(e.runtimeType);
    print(pilha.toString().split('\n').first);
  }
  try {
    final l = <int>[];
    l.first;
  } on StateError catch (e) {
    print('Error: ${e.message}');
  }
  var total = 0;
  lerCriancas('criancas.txt').then((cs) => total = cs.length);
  print('sem esperar: $total');
  final cs = await lerCriancas('criancas.txt');
  print('depois do await: ${cs.length}');
  final dois = await Future.wait([
    lerCriancas('criancas.txt'),
    lerCriancas('criancas.txt'),
  ]);
  print(dois.map((l) => l.length).toList());
  try {
    await lerCriancas('nao-existe.txt');
  } on PathNotFoundException catch (e) {
    print('não achou: ${e.path}');
  }
  await for (final c in tablet(['1042', '2077'])) {
    print('chegou $c');
  }
  final validos = await tablet(['1042', '', '3150'])
      .where((c) => c.isNotEmpty)
      .map((c) => 'criança $c')
      .toList();
  print(validos);
  final linhas = await File('criancas.txt')
      .openRead()
      .transform(utf8.decoder)
      .transform(const LineSplitter())
      .length;
  print('linhas: $linhas');
  final controle = StreamController<String>();
  controle.stream.listen((c) => print('ouvido $c'));
  controle.add('4001');
  await controle.close();
  print(jsonEncode({'crianca': '1042', 'bandejas': null}));
  final d = jsonDecode('[{"crianca": 1042}, {"crianca": "1042"}]') as List;
  for (final r in d) {
    print((r as Map)['crianca'].runtimeType);
  }
}
