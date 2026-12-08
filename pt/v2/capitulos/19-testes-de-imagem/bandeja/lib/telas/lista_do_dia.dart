import 'package:leste/leste.dart';
import 'package:material_ui/material_ui.dart';

import '../pecas/numero.dart';
import '../pecas/selo.dart';
import '../turno.dart';

/// As crianças do dia, em ordem de código.
class ListaDoDia extends StatelessWidget {
  const ListaDoDia({super.key, required this.turno});

  final Turno turno;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: turno,
      builder: (context, _) {
        final dia = turno.dia;
        final criancas = dia.criancas;
        if (criancas.isEmpty) {
          return const Center(
            child: Text('Ninguém passou pela fila ainda.'),
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _Resumo(dia),
            const Divider(height: 1),
            Expanded(
              child: ListView.builder(
                itemCount: criancas.length,
                itemBuilder: (context, i) {
                  final (codigo, contagem) = criancas[i];
                  return ListTile(
                    key: ValueKey(codigo),
                    leading: Text(
                      codigo,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    title: Text(frase(contagem)),
                    trailing: Selo(contagem),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class _Resumo extends StatelessWidget {
  const _Resumo(this.dia);

  final Dia dia;

  @override
  Widget build(BuildContext context) {
    final numeros = [
      ('${dia.criancas.length}', 'crianças'),
      ('${dia.refeicoes}', 'refeições'),
      ('${dia.pendentes.length}', 'sem contagem'),
      (reais(dia.valorEmCentavos), 'valor do dia'),
    ];
    return Card(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Row(
          children: [
            for (final (valor, rotulo) in numeros)
              Expanded(
                child: Numero(valor: valor, rotulo: rotulo),
              ),
          ],
        ),
      ),
    );
  }
}
