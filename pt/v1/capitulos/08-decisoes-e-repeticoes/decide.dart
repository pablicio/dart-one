void main() {
  final bandejas = 2;
  if (bandejas == 0) {
    print('contada: nenhuma bandeja');
  } else if (bandejas == 1) {
    print('contada: 1 refeição');
  } else {
    print('contada: $bandejas refeições');
  }
  final frase = bandejas == 1 ? 'refeição' : 'refeições';
  print(frase);
  print(3 > 2 && 2 > 1);
  print(3 > 2 || 1 > 2);
  print(!(3 > 2));
  print(0.1 + 0.2 == 0.3);
  final turno = 'tarde';
  switch (turno) {
    case 'manhã':
      print('café às 7h');
    case 'tarde':
      print('lanche às 15h');
    default:
      print('turno desconhecido');
  }
  var soma = 0;
  for (var i = 1; i <= 4; i++) {
    soma += i;
  }
  print(soma);
  final fila = ['1042', '2077', '', '3150'];
  for (final c in fila) {
    if (c.isEmpty) continue;
    print('criança $c');
  }
  var tentativas = 0;
  while (tentativas < 3) {
    tentativas++;
  }
  print(tentativas);
  var n = 10;
  do {
    n++;
  } while (n < 5);
  print(n);
  for (final c in fila) {
    if (c == '') {
      print('parou no vazio');
      break;
    }
  }
  var i = 5;
  print(i++);
  print(i);
  print(++i);
  print(2 + 3 * 4);
  print((2 + 3) * 4);
  print(17 ~/ 5 * 5 + 17 % 5);
}
