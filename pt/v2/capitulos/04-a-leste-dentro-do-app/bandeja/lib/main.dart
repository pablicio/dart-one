import 'package:leste/leste.dart';
import 'package:material_ui/material_ui.dart';

/// Os registros do dia 21 de outubro, como no volume 1.
const registros = <(Object?, Object?)>[
  (1042, 1),
  ('1042', null),
  (' 2077', 1),
  ('3150', null),
  (999, 2),
  (4001, 0),
  ('1O42', 1),
];

void main() {
  final dia = Dia(DateTime(2026, 10, 21));
  for (final (codigo, bandejas) in registros) {
    dia.registrar(codigo, bandejas);
  }
  runApp(BandejaApp(dia: dia));
}

class BandejaApp extends StatelessWidget {
  const BandejaApp({super.key, required this.dia});

  final Dia dia;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bandeja',
      home: Scaffold(
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(32),
          child: Text(
            lista(dia),
            style: const TextStyle(
              fontFamily: 'monospace',
              fontSize: 18,
            ),
          ),
        ),
      ),
    );
  }
}
