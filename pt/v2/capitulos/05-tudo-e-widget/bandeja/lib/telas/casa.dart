import 'package:leste/leste.dart';
import 'package:material_ui/material_ui.dart';

import '../pecas/numero.dart';

/// A casa do app: a barra de cima e o resumo do dia.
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
      body: Center(
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 48,
              children: [
                Numero(
                  valor: '${dia.criancas.length}',
                  rotulo: 'crianças',
                ),
                Numero(
                  valor: '${dia.refeicoes}',
                  rotulo: 'refeições',
                ),
                Numero(
                  valor: '${dia.pendentes.length}',
                  rotulo: 'sem contagem',
                ),
                Numero(
                  valor: reais(dia.valorEmCentavos),
                  rotulo: 'valor do dia',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
