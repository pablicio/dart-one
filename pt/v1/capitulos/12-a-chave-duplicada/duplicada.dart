void main() {
  var mapa = <Object, int>{};
  mapa[1042] = 1;
  mapa['1042'] = 1;
  print(mapa);
  print(mapa.length);

  var certo = <String, int>{};
  for (final chave in <Object>[1042, '1042']) {
    certo['$chave'] = 1;
  }
  print(certo);
  print(certo.length);
  print(1860 * 640 ~/ 100);
}
