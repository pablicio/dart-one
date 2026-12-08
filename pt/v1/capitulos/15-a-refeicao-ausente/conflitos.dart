void registrar(Map<String, int?> dia, String crianca,
    int? bandejas, List<String> conflitos) {
  final antes = dia[crianca];
  if (antes != null && bandejas != null &&
      antes != bandejas) {
    conflitos.add(crianca);
    return;
  }
  dia.update(crianca, (a) => a ?? bandejas,
      ifAbsent: () => bandejas);
}
List<String> pendentes(Map<String, int?> dia) => [
      for (final e in dia.entries)
        if (e.value == null) e.key,
    ];
void main() {
  final dia = <String, int?>{};
  final conf = <String>[];
  registrar(dia, '1042', 1, conf);
  registrar(dia, '1042', 2, conf);
  registrar(dia, '4001', 0, conf);
  registrar(dia, '4001', null, conf);
  print(dia);
  print(conf);
  print(pendentes(dia));
}
