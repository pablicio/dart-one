void main() {
  const codigo = ' 1042 ';
  print('[${codigo.trim()}]');
  print(codigo.length);
  print(codigo.trim().length);
  print('1042' == ' 1042'.trim());
  print('42'.padLeft(4, '0'));
  print('1042;2077;3150'.split(';'));
  print('Cantina Leste'.toUpperCase());
  print('Cantina Leste'.contains('Leste'));
  print('1042'.startsWith('10'));
  print('Cantina Escolar Leste'.substring(8, 15));
  print('1O42'.replaceAll('O', '0'));
  print('maçã'.length);
  print('ação' == 'ação');
  print('b'.compareTo('a'));
  print(r'R$ 6,40 e \n');
  print('linha 1\nlinha 2');
  const lista = '''
CANTINA ESCOLAR LESTE
LISTA DAS 11H''';
  print(lista);
  final digitos = RegExp(r'^\d{4}$');
  print(digitos.hasMatch('1042'));
  print(digitos.hasMatch('1O42'));
  print(digitos.hasMatch('10420'));
  final sb = StringBuffer();
  for (final c in ['1042', '2077']) {
    sb.writeln('criança $c');
  }
  print(sb.toString().trim());
  print('a' * 3);
  print('Leste'[0]);
  print('${1860 * 640 ~/ 100}');
  print('x'.isEmpty);
  print(''.isEmpty);
}
