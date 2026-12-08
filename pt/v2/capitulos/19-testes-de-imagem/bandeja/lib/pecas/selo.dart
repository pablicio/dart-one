import 'package:leste/leste.dart';
import 'package:material_ui/material_ui.dart';

/// O selo que separa a contagem que veio da que não veio.
class Selo extends StatelessWidget {
  const Selo(this.contagem, {super.key});

  final Contagem contagem;

  @override
  Widget build(BuildContext context) {
    final cores = Theme.of(context).colorScheme;
    final (texto, fundo, frente) = switch (contagem) {
      Contada() => (
        'contada',
        cores.primaryContainer,
        cores.onPrimaryContainer,
      ),
      Pendente() => (
        'não veio',
        cores.tertiaryContainer,
        cores.onTertiaryContainer,
      ),
    };
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: fundo,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        texto,
        style: TextStyle(color: frente, fontSize: 14),
      ),
    );
  }
}
