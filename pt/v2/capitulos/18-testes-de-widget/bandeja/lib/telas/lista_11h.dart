import 'package:leste/leste.dart';
import 'package:material_ui/material_ui.dart';

import '../turno.dart';

/// O papel das 11h, na tela, com a função do volume 1.
class Lista11h extends StatelessWidget {
  const Lista11h({super.key, required this.turno});

  final Turno turno;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: turno,
      builder: (context, _) {
        final nome = turno.cantina.toUpperCase();
        final linhas = lista(turno.dia).split('\n');
        linhas[0] = 'CANTINA ESCOLAR $nome - LISTA DAS 11H';
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: Container(
              width: 620,
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: const Color(0xFFFFFDF6),
                borderRadius: BorderRadius.circular(4),
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 12,
                    color: Color(0x33000000),
                  ),
                ],
              ),
              child: SelectableText(
                linhas.join('\n'),
                style: const TextStyle(
                  fontFamily: 'NotoSansMono',
                  fontSize: 15,
                  height: 1.5,
                  color: Color(0xFF222222),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
