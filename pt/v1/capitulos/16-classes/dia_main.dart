import 'lib/dia.dart';

void main() {
  final terca = Dia('terça, 20 de outubro');
  terca.registrar('1042', 1);
  terca.registrar('1042', null);
  terca.registrar('3150', null);
  terca.registrar('2077', 2);
  print(terca.criancas);
  print(terca.pendentes);
  print(terca.refeicoes);
  print(terca.valorEmCentavos());
  print(Dia.precoEmCentavos);
  print(terca.data);
}
