void registrar(Map<String, int?> dia, String crianca, int? bandejas) {
  dia.update(
    crianca,
    (antes) => antes ?? bandejas,
    ifAbsent: () => bandejas,
  );
}

List<String> pendentes(Map<String, int?> dia) => [
      for (final e in dia.entries)
        if (e.value == null) e.key,
    ];

int contadas(Map<String, int?> dia) =>
    dia.values.whereType<int>().fold(0, (s, b) => s + b);

void main() {
  final dia = <String, int?>{};
  registrar(dia, '1042', 1);
  registrar(dia, '1042', null);
  registrar(dia, '2077', null);
  registrar(dia, '2077', 1);
  registrar(dia, '3150', null);
  print(dia);
  print(pendentes(dia));
  print(contadas(dia));
  final errado = <String, int?>{};
  errado['1042'] = 1;
  errado['1042'] = null;
  print(errado);
}
