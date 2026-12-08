import 'package:material_ui/material_ui.dart';

/// O teclado numérico grande da fila.
class Teclado extends StatelessWidget {
  const Teclado({
    super.key,
    required this.aoDigitar,
    required this.aoApagar,
    required this.aoLimpar,
  });

  final ValueChanged<String> aoDigitar;
  final VoidCallback aoApagar;
  final VoidCallback aoLimpar;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final linha in const ['123', '456', '789'])
          _linha([
            for (final d in linha.split(''))
              _Tecla(
                rotulo: Text(d),
                aoTocar: () => aoDigitar(d),
              ),
          ]),
        _linha([
          _Tecla(
            rotulo: const Icon(
              Icons.backspace_outlined,
              semanticLabel: 'Apagar',
            ),
            dica: 'Apagar o último algarismo',
            aoTocar: aoApagar,
          ),
          _Tecla(
            rotulo: const Text('0'),
            aoTocar: () => aoDigitar('0'),
          ),
          _Tecla(
            rotulo: const Icon(
              Icons.clear,
              semanticLabel: 'Limpar',
            ),
            dica: 'Limpar o código',
            aoTocar: aoLimpar,
          ),
        ]),
      ],
    );
  }

  Widget _linha(List<Widget> teclas) {
    return Expanded(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final t in teclas) Expanded(child: t),
        ],
      ),
    );
  }
}

class _Tecla extends StatelessWidget {
  const _Tecla({
    required this.rotulo,
    required this.aoTocar,
    this.dica,
  });

  final Widget rotulo;
  final VoidCallback aoTocar;
  final String? dica;

  @override
  Widget build(BuildContext context) {
    final botao = FilledButton.tonal(
      onPressed: aoTocar,
      style: FilledButton.styleFrom(
        textStyle: Theme.of(context)
            .textTheme
            .headlineLarge,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      child: rotulo,
    );
    return Padding(
      padding: const EdgeInsets.all(6),
      child: dica == null
          ? botao
          : Tooltip(message: dica!, child: botao),
    );
  }
}
