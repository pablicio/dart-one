import 'contagem.dart';
import 'dia.dart';

const _dias = [
  'segunda', 'terça', 'quarta', 'quinta',
  'sexta', 'sábado', 'domingo',
];
const _meses = [
  'janeiro', 'fevereiro', 'março', 'abril',
  'maio', 'junho', 'julho', 'agosto',
  'setembro', 'outubro', 'novembro', 'dezembro',
];

String porExtenso(DateTime d) =>
    '${_dias[d.weekday - 1]}, ${d.day} de '
    '${_meses[d.month - 1]} de ${d.year}';

/// Centavos escritos em reais: 2560 vira R\$ 25,60.
String reais(int centavos) {
  final dois = (centavos % 100).toString().padLeft(2, '0');
  return 'R\$ ${centavos ~/ 100},$dois';
}

String coluna(String codigo, String texto) =>
    '${codigo.padRight(6)}$texto';

/// O papel das 11h.
String lista(Dia dia) {
  final cs = dia.criancas;
  return [
    'CANTINA ESCOLAR LESTE - LISTA DAS 11H',
    porExtenso(dia.data),
    '',
    for (final (c, contagem) in cs) coluna(c, frase(contagem)),
    '',
    'Crianças: ${cs.length}. '
        'Refeições: ${dia.refeicoes}. '
        'Sem contagem: ${dia.pendentes.length}.',
    if (dia.recusados.length > 0) ...[
      '',
      'Recusados (${dia.recusados.length}):',
      for (final p in dia.recusados.linhas) '  $p',
    ],
  ].join('\n');
}
