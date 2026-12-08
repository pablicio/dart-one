import 'package:leste/leste.dart';
import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'turno.dart';

void main() {
  final turno = Turno(
    cantina: 'Leste',
    dia: Dia(DateTime.now()),
  );
  runApp(BandejaApp(turno: turno));
}
