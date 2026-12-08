import 'dart:io';

Stream<String> tablet(List<String> codigos) async* {
  for (final c in codigos) {
    await Future.delayed(Duration(milliseconds: 10));
    yield c;
  }
}

Future<void> contarAoVivo(Stream<String> registros) async {
  final vistas = <String>{};
  await for (final c in registros) {
    final nova = vistas.add(c);
    if (nova) {
      print('${vistas.length} crianças até agora');
    }
  }
}

Future<int> distintas(Stream<String> registros) async {
  final vistas = <String>{};
  await for (final c in registros
      .map((c) => c.trim())
      .where((c) => c.isNotEmpty)) {
    vistas.add(c);
  }
  return vistas.length;
}

Future<List<String>> lerCriancas(String caminho) async {
  return File(caminho).readAsLines();
}

Future<List<String>?> talvez(String caminho) async {
  try {
    return await lerCriancas(caminho);
  } on PathNotFoundException {
    stderr.writeln('faltou: $caminho');
    return null;
  }
}

Future<int> tres() async => 3;

Future<void> main() async {
  await contarAoVivo(tablet(['1042', '2077', '1042']));
  print(await distintas(tablet(['1042', ' 1042', '', '2077'])));
  final r = await Future.wait(
      [talvez('criancas.txt'), talvez('novo.txt')]);
  final juntos = [for (final l in r) ...?l];
  print(juntos);
  print(tres());
  final s = tablet(['1']);
  await s.toList();
  try {
    await s.toList();
  } catch (e) {
    print(e);
  }
}
