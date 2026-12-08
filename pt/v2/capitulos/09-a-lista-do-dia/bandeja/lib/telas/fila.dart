import 'package:leste/leste.dart';
import 'package:material_ui/material_ui.dart';

import '../pecas/teclado.dart';
import '../pecas/visor.dart';

/// A tela da fila, onde cada criança é registrada.
class Fila extends StatefulWidget {
  const Fila({super.key, required this.dia});

  final Dia dia;

  @override
  State<Fila> createState() => _FilaState();
}

class _FilaState extends State<Fila> {
  var _codigo = '';
  (String, Contagem)? _ultima;

  bool get _pronto => _codigo.length == 4;

  void _digitar(String algarismo) {
    if (_pronto) return;
    setState(() => _codigo += algarismo);
  }

  void _apagar() {
    if (_codigo.isEmpty) return;
    setState(() {
      _codigo = _codigo.substring(0, _codigo.length - 1);
    });
  }

  void _limpar() => setState(() => _codigo = '');

  Contagem? _contagemDe(String codigo) {
    for (final (c, contagem) in widget.dia.criancas) {
      if (c == codigo) return contagem;
    }
    return null;
  }

  void _registrar(int? bandejas) {
    final codigo = _codigo;
    final antes = _contagemDe(codigo);
    widget.dia.registrar(codigo, bandejas);
    final depois = _contagemDe(codigo);
    final aviso = switch ((antes, depois)) {
      (_, null) => '$codigo foi recusado',
      (null, final d?) => '$codigo, ${frase(d)}',
      (Pendente(), Contada() && final d) =>
        '$codigo agora está ${frase(d)}',
      (Contada() && final a, _) =>
        '$codigo já estava ${frase(a)}',
      (Pendente(), Pendente()) =>
        '$codigo continua sem contagem',
    };
    setState(() {
      _codigo = '';
      if (depois != null) _ultima = (codigo, depois);
    });
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(aviso)));
  }

  @override
  Widget build(BuildContext context) {
    final textos = Theme.of(context).textTheme;
    final registrar = _pronto ? _registrar : null;
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Column(
              children: [
                Text(
                  'Código da criança',
                  style: textos.titleLarge,
                ),
                const SizedBox(height: 12),
                Visor(codigo: _codigo),
                const SizedBox(height: 16),
                Expanded(
                  child: Teclado(
                    aoDigitar: _digitar,
                    aoApagar: _apagar,
                    aoLimpar: _limpar,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 32),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.stretch,
              children: [
                Text('Bandejas', style: textos.titleLarge),
                const SizedBox(height: 12),
                Expanded(
                  child: _Bandejas(aoEscolher: registrar),
                ),
                const SizedBox(height: 16),
                _Ultima(_ultima),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Os botões das bandejas, de 0 a 3, e o "sem contagem".
class _Bandejas extends StatelessWidget {
  const _Bandejas({required this.aoEscolher});

  /// Nulo enquanto o código não tem quatro algarismos.
  final void Function(int?)? aoEscolher;

  @override
  Widget build(BuildContext context) {
    final escolher = aoEscolher;
    final textos = Theme.of(context).textTheme;
    final cantos = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    );
    Widget botao(int n) => Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: FilledButton(
          onPressed: escolher == null
              ? null
              : () => escolher(n),
          style: FilledButton.styleFrom(
            textStyle: textos.headlineSmall,
            shape: cantos,
          ),
          child: Text(rotuloBandejas(n)),
        ),
      ),
    );
    Widget linha(int a, int b) => Expanded(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [botao(a), botao(b)],
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        linha(0, 1),
        linha(2, 3),
        Padding(
          padding: const EdgeInsets.all(6),
          child: OutlinedButton.icon(
            onPressed: escolher == null
                ? null
                : () => escolher(null),
            icon: const Icon(Icons.help_outline),
            label: const Text('Sem contagem'),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(64),
              textStyle: textos.titleLarge,
              shape: cantos,
            ),
          ),
        ),
      ],
    );
  }
}

/// A última criança registrada, com a frase da leste.
class _Ultima extends StatelessWidget {
  const _Ultima(this.ultima);

  final (String, Contagem)? ultima;

  @override
  Widget build(BuildContext context) {
    final textos = Theme.of(context).textTheme;
    final texto = switch (ultima) {
      null => 'Ninguém registrado ainda',
      (final codigo, final contagem) =>
        'Última: $codigo, ${frase(contagem)}',
    };
    return Card.outlined(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(texto, style: textos.titleMedium),
      ),
    );
  }
}

/// "1 bandeja", "2 bandejas" e assim por diante.
String rotuloBandejas(int n) =>
    n == 1 ? '1 bandeja' : '$n bandejas';
