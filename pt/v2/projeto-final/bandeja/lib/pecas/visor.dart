import 'package:material_ui/material_ui.dart';

/// As quatro casas do código que está sendo digitado.
class Visor extends StatelessWidget {
  const Visor({super.key, required this.codigo});

  final String codigo;

  @override
  Widget build(BuildContext context) {
    final cores = Theme.of(context).colorScheme;
    final estilo = Theme.of(context).textTheme.displayMedium
        ?.copyWith(
          color: cores.primary,
          fontWeight: FontWeight.w700,
        );
    return Semantics(
      label: 'Código digitado',
      value: codigo.isEmpty ? 'vazio' : codigo,
      excludeSemantics: true,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (var i = 0; i < 4; i++)
            Container(
              width: 76,
              height: 96,
              margin: const EdgeInsets.all(6),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: cores.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: i == codigo.length
                      ? cores.primary
                      : cores.outlineVariant,
                  width: i == codigo.length ? 3 : 1,
                ),
              ),
              child: Text(
                i < codigo.length ? codigo[i] : '',
                style: estilo,
              ),
            ),
        ],
      ),
    );
  }
}
