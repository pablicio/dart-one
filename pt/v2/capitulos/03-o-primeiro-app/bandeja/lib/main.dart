import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const BandejaApp());
}

class BandejaApp extends StatelessWidget {
  const BandejaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Bandeja',
      home: Scaffold(
        body: Center(
          child: Text(
            'Bandeja, cantina Leste',
            style: TextStyle(fontSize: 40),
          ),
        ),
      ),
    );
  }
}
