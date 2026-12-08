void main() {
  print(7 / 2);
  print(7 ~/ 2);
  print(7 % 2);
  print((7 / 2).runtimeType);
  print(1860 * 6.40);
  print(3.7.toInt());
  print(3.5.round());
  print(2.5.round());
  print(1042.toDouble());
  print(int.parse('1042'));
  print(int.tryParse('1O42'));
  print(int.tryParse(' 1042'));
  print(double.parse('6.40'));
  print(1042.toString() == '1042');
  print(9223372036854775807 + 1);
  num n = 3;
  print(n.runtimeType);
  n = 3.5;
  print(n.runtimeType);
  print(1042 is int);
  print('1042' is int);
  dynamic d = 'oi';
  print(d.length);
  Object o = 'oi';
  print((o as String).length);
}
