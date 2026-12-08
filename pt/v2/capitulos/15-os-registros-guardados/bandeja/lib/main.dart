import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'guarda.dart';
import 'turno.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final turno = await Turno.abrir(
    cantina: 'Leste',
    data: DateTime.now(),
    guarda: await Guarda.abrir(),
  );
  runApp(BandejaApp(turno: turno));
}
