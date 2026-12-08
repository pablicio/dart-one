void main() {
  String? obs;
  print(obs?.length);
  print(obs?.toUpperCase());
  obs = 'tablet sem bateria';
  print(obs?.length);
  int? daTarde;
  daTarde ??= 0;
  print(daTarde);
  int? outro = 3;
  outro ??= 9;
  print(outro);
  final contagens = <int?>[1, null, 2, null];
  print(contagens.whereType<int>().toList());
  print(contagens.where((c) => c == null).length);
  List<int>? talvez;
  print(talvez?.length);
  print(talvez?.length ?? 0);
  final bandejas = {'1042': 1};
  final b = bandejas['2077'];
  print(b == null ? 'não está no mapa' : 'contada: $b');
  String nome(String? n) => n ?? 'sem nome';
  print(nome(null));
  final mapa = <String, int?>{'3150': null};
  print(mapa.containsKey('3150'));
  print(mapa['3150']);
  print(mapa.containsKey('9999'));
  print(mapa['9999']);
}
