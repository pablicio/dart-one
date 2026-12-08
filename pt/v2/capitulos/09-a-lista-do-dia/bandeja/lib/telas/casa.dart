import 'package:leste/leste.dart';
import 'package:material_ui/material_ui.dart';

import 'fila.dart';
import 'lista_do_dia.dart';

/// A casa do app: a fila e a lista do dia, lado a lado.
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
      body: Row(
        children: [
          Expanded(child: Fila(dia: dia)),
          const VerticalDivider(width: 1),
          SizedBox(width: 480, child: ListaDoDia(dia: dia)),
        ],
      ),
    );
  }
}
