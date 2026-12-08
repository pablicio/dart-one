import 'dart:convert';
import 'dart:io';

Future<void> main() async {
  final texto = await File('registros.json').readAsString();
  final dados = jsonDecode(texto);
  print(dados.runtimeType);
  for (final r in dados as List) {
    switch (r) {
      case {'crianca': final Object c, 'bandejas': final int? b}:
        print('${c.runtimeType} $c -> $b');
      default:
        print('sem forma: $r');
    }
  }
  final saida = {'data': '2026-10-21', 'criancas': 5, 'pendentes': ['3150']};
  print(jsonEncode(saida));
  print(const JsonEncoder.withIndent('  ').convert(saida));
  await File('resumo.json').writeAsString(jsonEncode(saida));
  print(await File('resumo.json').exists());
  final nomes = await Directory('.')
      .list()
      .where((e) => e.path.endsWith('.json'))
      .map((e) => e.uri.pathSegments.last)
      .toList();
  nomes.sort();
  print(nomes);
  print(jsonDecode('1042').runtimeType);
  print(jsonDecode('1042.0').runtimeType);
  print(jsonDecode('"1042"').runtimeType);
  final m = jsonDecode('{"a": 1}');
  print(m.runtimeType);
}
