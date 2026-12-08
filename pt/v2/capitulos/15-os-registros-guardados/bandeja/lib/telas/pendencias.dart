import 'package:material_ui/material_ui.dart';

import '../turno.dart';
import 'fila.dart';

/// As contagens que não vieram e os códigos recusados.
class PendenciasTela extends StatelessWidget {
  const PendenciasTela({super.key, required this.turno});

  final Turno turno;

  Future<void> _contar(
    BuildContext context,
    String c,
  ) async {
    final bandejas = await showDialog<int>(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text('Quantas bandejas $c levou?'),
        children: [
          for (var n = 0; n <= 3; n++)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, n),
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Text(
                  rotuloBandejas(n),
                  style: const TextStyle(fontSize: 20),
                ),
              ),
            ),
        ],
      ),
    );
    if (bandejas == null || !context.mounted) return;
    final aviso = turno.registrar(c, bandejas);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(aviso)));
  }

  @override
  Widget build(BuildContext context) {
    final textos = Theme.of(context).textTheme;
    return ListenableBuilder(
      listenable: turno,
      builder: (context, _) {
        final pendentes = turno.dia.pendentes;
        final recusados = turno.dia.recusados.linhas;
        return ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text('Sem contagem', style: textos.titleLarge),
            const SizedBox(height: 8),
            if (pendentes.isEmpty)
              const ListTile(
                title: Text('Todas as contagens vieram.'),
              ),
            for (final c in pendentes)
              ListTile(
                leading: const Icon(Icons.help_outline),
                title: Text(c),
                subtitle: const Text('contagem não veio'),
                trailing: FilledButton(
                  onPressed: () => _contar(context, c),
                  child: const Text('Contar'),
                ),
              ),
            const SizedBox(height: 24),
            Text('Recusados', style: textos.titleLarge),
            const SizedBox(height: 8),
            if (recusados.isEmpty)
              const ListTile(
                title: Text('Nenhum código recusado.'),
              ),
            for (final linha in recusados)
              ListTile(
                leading: const Icon(Icons.block),
                title: Text(linha),
              ),
          ],
        );
      },
    );
  }
}
