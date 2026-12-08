import 'dart:convert';
void main() {
  print(jsonDecode('[1, 2]').runtimeType);
  final rs = [
    {'crianca': 1042, 'bandejas': null},
    {'crianca': null, 'bandejas': 1},
    {'crianca': '1042', 'bandejas': 1, 'turno': 'manha'},
    {'bandejas': 1},
  ];
  for (final r in rs) {
    switch (r) {
      case {'crianca': final Object c, 'bandejas': final int? b}:
        print('casa $c $b');
      default:
        print('não casa');
    }
  }
}
