import 'package:material_ui/material_ui.dart';

import 'tema.dart';
import 'telas/casa.dart';
import 'turno.dart';

class BandejaApp extends StatelessWidget {
  const BandejaApp({super.key, required this.turno});

  final Turno turno;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bandeja',
      theme: tema(Brightness.light),
      darkTheme: tema(Brightness.dark),
      locale: const Locale('pt', 'BR'),
      supportedLocales: const [Locale('pt', 'BR')],
      localizationsDelegates:
          GlobalMaterialLocalizations.delegates,
      home: Casa(turno: turno),
    );
  }
}
