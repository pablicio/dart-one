import 'package:material_ui/material_ui.dart';

/// Um número em destaque, com o rótulo embaixo.
class Numero extends StatelessWidget {
  const Numero({
    super.key,
    required this.valor,
    required this.rotulo,
  });

  final String valor;
  final String rotulo;

  @override
  Widget build(BuildContext context) {
    final textos = Theme.of(context).textTheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(valor, style: textos.headlineMedium),
        Text(rotulo, style: textos.labelLarge),
      ],
    );
  }
}
