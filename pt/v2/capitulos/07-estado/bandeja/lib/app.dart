import 'package:leste/leste.dart';
import 'package:material_ui/material_ui.dart';

import 'telas/casa.dart';

class BandejaApp extends StatelessWidget {
  const BandejaApp({super.key, required this.dia});

  final Dia dia;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bandeja',
      home: Casa(dia: dia),
    );
  }
}
