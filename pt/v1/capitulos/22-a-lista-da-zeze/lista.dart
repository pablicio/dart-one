const diasDaSemana = [
  'segunda', 'terça', 'quarta', 'quinta', 'sexta', 'sábado', 'domingo'
];
const meses = [
  'janeiro', 'fevereiro', 'março', 'abril', 'maio', 'junho', 'julho',
  'agosto', 'setembro', 'outubro', 'novembro', 'dezembro'
];

String porExtenso(DateTime d) =>
    '${diasDaSemana[d.weekday - 1]}, ${d.day} de '
    '${meses[d.month - 1]} de ${d.year}';

String coluna(String codigo, String frase) =>
    '${codigo.padRight(6)}${frase}';

void main() {
  final d = DateTime(2026, 10, 21);
  print(porExtenso(d));
  print(DateTime(2026, 8, 17).weekday);
  print(coluna('1042', 'contada: 1 refeição'));
  print(coluna('3150', 'contagem não veio'));
  final linhas = [
    'CANTINA ESCOLAR LESTE - LISTA DAS 11H',
    'Quarta, 21 de outubro',
    '',
    for (final c in ['1042', '2077']) coluna(c, 'contada: 1 refeição'),
    '',
    'Pendências (2):',
    for (final p in ['1O42: letra no lugar de dígito', '31500: cinco dígitos']) '  $p',
  ];
  print(linhas.join('\n'));
}
