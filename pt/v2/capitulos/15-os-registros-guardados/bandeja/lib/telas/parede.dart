import 'package:material_ui/material_ui.dart';

import '../turno.dart';

/// O número do dia em letras enormes, para a TV da cozinha.
class Parede extends StatelessWidget {
  const Parede({super.key, required this.turno});

  final Turno turno;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1D21),
      body: SafeArea(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => Navigator.pop(context),
          child: LayoutBuilder(
            builder: (context, limites) =>
                ListenableBuilder(
                  listenable: turno,
                  builder: (context, _) =>
                      _numeros(limites.biggest),
                ),
          ),
        ),
      ),
    );
  }

  Widget _numeros(Size area) {
    final base = area.shortestSide;
    final dia = turno.dia;
    final pendentes = dia.pendentes.length;
    TextStyle estilo(double fator, Color cor) => TextStyle(
      fontSize: base * fator,
      color: cor,
      fontWeight: FontWeight.w700,
      height: 1.15,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Cantina ${turno.cantina}',
          textAlign: TextAlign.center,
          style: estilo(0.06, const Color(0xFF9FC9CF)),
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            '${dia.refeicoes}',
            style: estilo(0.45, Colors.white),
          ),
        ),
        Text(
          'refeições',
          textAlign: TextAlign.center,
          style: estilo(0.08, Colors.white),
        ),
        SizedBox(height: base * 0.04),
        Text(
          pendentes == 0
              ? 'todas as contagens vieram'
              : 'sem contagem: $pendentes',
          textAlign: TextAlign.center,
          style: estilo(0.05, const Color(0xFFFFC857)),
        ),
      ],
    );
  }
}
