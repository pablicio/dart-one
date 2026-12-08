import 'package:leste/leste.dart';
import 'package:material_ui/material_ui.dart';

import 'fila.dart';

/// A casa do app: a barra de cima e a fila.
class Casa extends StatelessWidget {
  const Casa({super.key, required this.dia});

  final Dia dia;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bandeja · Cantina Leste'),
        actions: [
          Text(porExtenso(dia.data)),
          const SizedBox(width: 24),
        ],
      ),
      body: Fila(dia: dia),
    );
  }
}
