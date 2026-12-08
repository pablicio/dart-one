import 'package:material_ui/material_ui.dart';

import '../turno.dart';

/// A tela da parede, por enquanto só com o número.
class Parede extends StatelessWidget {
  const Parede({super.key, required this.turno});

  final Turno turno;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1D21),
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => Navigator.pop(context),
        child: Center(
          child: ListenableBuilder(
            listenable: turno,
            builder: (context, _) => Text(
              '${turno.dia.refeicoes}',
              style: const TextStyle(
                fontSize: 200,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
