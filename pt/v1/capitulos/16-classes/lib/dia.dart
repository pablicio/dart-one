class Dia {
  static const precoEmCentavos = 640;

  final String data;
  final _bandejas = <String, int?>{};

  Dia(this.data);

  void registrar(String crianca, int? bandejas) {
    _bandejas.update(
      crianca,
      (antes) => antes ?? bandejas,
      ifAbsent: () => bandejas,
    );
  }

  int get criancas => _bandejas.length;

  List<String> get pendentes => [
        for (final e in _bandejas.entries)
          if (e.value == null) e.key,
      ];

  int get refeicoes => _bandejas.values
      .whereType<int>()
      .fold(0, (s, b) => s + b);

  int valorEmCentavos() => refeicoes * precoEmCentavos;

  String get valorEmReais {
    final c = valorEmCentavos();
    final dois = (c % 100).toString().padLeft(2, '0');
    return 'R\$ ${c ~/ 100},$dois';
  }

  void registrarVarios(Map<String, int?> registros) {
    for (final e in registros.entries) {
      registrar(e.key, e.value);
    }
  }

  Map<String, int?> get bandejas =>
      Map.unmodifiable(_bandejas);
}
