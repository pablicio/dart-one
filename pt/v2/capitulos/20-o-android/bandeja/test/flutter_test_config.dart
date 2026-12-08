import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Roda antes dos testes da pasta e carrega as fontes do app,
/// para que os textos e os ícones apareçam de verdade.
Future<void> testExecutable(
  FutureOr<void> Function() testMain,
) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  final texto = await rootBundle.loadString(
    'FontManifest.json',
  );
  for (final item in jsonDecode(texto) as List<Object?>) {
    if (item case {
      'family': String familia,
      'fonts': List fs,
    }) {
      final carregador = FontLoader(familia);
      for (final f in fs) {
        if (f case {'asset': String arquivo}) {
          carregador.addFont(rootBundle.load(arquivo));
        }
      }
      await carregador.load();
    }
  }
  await testMain();
}
