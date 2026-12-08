const precoEmCentavos = 640;

int valorEmCentavos(int refeicoes) => refeicoes * precoEmCentavos;

String reais(int centavos) {
  final inteiros = centavos ~/ 100;
  final dois = (centavos % 100).toString().padLeft(2, '0');
  return 'R\$ $inteiros,$dois';
}

String linha(String crianca, int bandejas, [String separador = ': ']) =>
    '$crianca$separador$bandejas';

String resumo({required String escola, int refeicoes = 0, String? obs}) =>
    '$escola: $refeicoes refeições${obs == null ? '' : ' ($obs)'}';

void avisar(String texto) {
  print('AVISO: $texto');
}

void main() {
  print(valorEmCentavos(1860));
  print(reais(valorEmCentavos(1860)));
  print(reais(5));
  print(linha('1042', 1));
  print(linha('1042', 1, ' | '));
  print(resumo(escola: 'Leste', refeicoes: 212));
  print(resumo(refeicoes: 3, escola: 'Norte', obs: 'tablet sem bateria'));
  print(resumo(escola: 'Sul'));
  avisar('teste');
  final r = avisar('x');
}
