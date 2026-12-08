import 'package:leste/leste.dart';
import 'package:material_ui/material_ui.dart';

import '../turno.dart';
import 'fila.dart';
import 'lista_do_dia.dart';

/// A casa do app: a fila e a lista do dia, lado a lado.
class Casa extends StatelessWidget {
  const Casa({super.key, required this.turno});

  final Turno turno;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bandeja · Cantina ${turno.cantina}'),
        actions: [
          Text(porExtenso(turno.dia.data)),
          const SizedBox(width: 24),
        ],
      ),
      body: Row(
        children: [
          Expanded(child: Fila(turno: turno)),
          const VerticalDivider(width: 1),
          SizedBox(
            width: 480,
            child: ListaDoDia(turno: turno),
          ),
        ],
      ),
    );
  }
}
