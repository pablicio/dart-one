import 'package:leste/leste.dart';
import 'package:material_ui/material_ui.dart';

import '../turno.dart';
import 'fila.dart';
import 'lista_11h.dart';
import 'lista_do_dia.dart';
import 'parede.dart';
import 'pendencias.dart';

/// A casa do app: a barra de cima e as quatro telas.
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
      PendenciasTela(turno: turno),
    ];
    final corpo = IndexedStack(
      index: _aba,
      children: telas,
    );
    final deitado = MediaQuery.sizeOf(context).width >= 840;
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
      body: deitado
          ? Row(
              children: [
                _trilho(),
                const VerticalDivider(width: 1),
                Expanded(child: corpo),
              ],
            )
          : corpo,
      bottomNavigationBar: deitado ? null : _barra(),
    );
  }

  Widget _icone(int i, {bool marcado = false}) {
    final icones = marcado ? _marcados : _icones;
    if (i != 3) return Icon(icones[i]);
    return ListenableBuilder(
      listenable: widget.turno,
      builder: (context, _) {
        final n = widget.turno.dia.pendentes.length;
        return Badge(
          isLabelVisible: n > 0,
          label: Text('$n'),
          child: Icon(icones[i]),
        );
      },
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
            icon: _icone(i),
            selectedIcon: _icone(i, marcado: true),
            label: Text(_rotulos[i]),
          ),
      ],
    );
  }

  Widget _barra() {
    return NavigationBar(
      selectedIndex: _aba,
      onDestinationSelected: (i) =>
          setState(() => _aba = i),
      destinations: [
        for (var i = 0; i < _rotulos.length; i++)
          NavigationDestination(
            icon: _icone(i),
            selectedIcon: _icone(i, marcado: true),
            label: _rotulos[i],
          ),
      ],
    );
  }
}

const _rotulos = [
  'Fila',
  'Lista do dia',
  'Lista das 11h',
  'Pendências',
];

const _icones = [
  Icons.dialpad_outlined,
  Icons.list_alt_outlined,
  Icons.receipt_long_outlined,
  Icons.pending_actions_outlined,
];

const _marcados = [
  Icons.dialpad,
  Icons.list_alt,
  Icons.receipt_long,
  Icons.pending_actions,
];
