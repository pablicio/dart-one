import 'package:leste/leste.dart';
import 'package:material_ui/material_ui.dart';

import '../turno.dart';
import 'fila.dart';
import 'lista_11h.dart';
import 'lista_do_dia.dart';
import 'parede.dart';

/// A casa do app: a barra de cima e as telas do trilho.
class Casa extends StatefulWidget {
  const Casa({super.key, required this.turno});

  final Turno turno;

  @override
  State<Casa> createState() => _CasaState();
}

class _CasaState extends State<Casa> {
  var _aba = 0;

  void _abrirParede() {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => Parede(turno: widget.turno),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final turno = widget.turno;
    final telas = [
      Fila(turno: turno),
      ListaDoDia(turno: turno),
      Lista11h(turno: turno),
    ];
    final corpo = IndexedStack(
      index: _aba,
      children: telas,
    );
    return Scaffold(
      appBar: AppBar(
        title: Text('Bandeja · Cantina ${turno.cantina}'),
        actions: [
          Text(porExtenso(turno.dia.data)),
          const SizedBox(width: 8),
          IconButton(
            icon: const Icon(Icons.tv),
            tooltip: 'Tela da parede',
            onPressed: _abrirParede,
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Row(
        children: [
          _trilho(),
          const VerticalDivider(width: 1),
          Expanded(child: corpo),
        ],
      ),
    );
  }

  Widget _trilho() {
    return NavigationRail(
      selectedIndex: _aba,
      onDestinationSelected: (i) =>
          setState(() => _aba = i),
      labelType: NavigationRailLabelType.all,
      destinations: [
        for (var i = 0; i < _rotulos.length; i++)
          NavigationRailDestination(
            icon: Icon(_icones[i]),
            selectedIcon: Icon(_marcados[i]),
            label: Text(_rotulos[i]),
          ),
      ],
    );
  }
}

const _rotulos = ['Fila', 'Lista do dia', 'Lista das 11h'];

const _icones = [
  Icons.dialpad_outlined,
  Icons.list_alt_outlined,
  Icons.receipt_long_outlined,
];

const _marcados = [
  Icons.dialpad,
  Icons.list_alt,
  Icons.receipt_long,
];
