import 'lib/dia.dart';
void main() {
  final d = Dia('x');
  d.registrarVarios({'1042': 1, '2077': 2});
  print(d.valorEmReais);
  try { d.bandejas['9'] = 1; } catch (e) { print(e); }
  print(d.bandejas);
}
