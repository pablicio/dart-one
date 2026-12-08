const precoEmCentavos = 640;
final abertura = DateTime(2026, 8, 17);

void main() {
  var total = 0;
  total = total + precoEmCentavos;
  final hoje = DateTime(2026, 10, 21);
  print(total);
  print(hoje.difference(abertura).inDays);
  const escolas = ['Leste', 'Norte'];
  final fila = ['1042', '2077'];
  fila.add('3150');
  print(fila);
  late String turno;
  turno = 'manhã';
  print(turno);
  {
    var total = 99;
    print('dentro: $total');
  }
  print('fora: $total');
  try {
    escolas.add('Sul');
  } catch (e) {
    print(e);
  }
}
