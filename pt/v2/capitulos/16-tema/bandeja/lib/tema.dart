import 'package:material_ui/material_ui.dart';

/// O petróleo da rede de cantinas.
const petroleo = Color(0xFF067A8A);

/// Os cantos de todas as peças do app.
const raio = 16.0;

ThemeData tema(Brightness brilho) {
  final cores = ColorScheme.fromSeed(
    seedColor: petroleo,
    brightness: brilho,
  );
  final base = ThemeData(
    colorScheme: cores,
    fontFamily: 'NotoSans',
  );
  final textos = base.textTheme.copyWith(
    titleLarge: base.textTheme.titleLarge?.copyWith(
      fontWeight: FontWeight.w700,
    ),
    headlineMedium: base.textTheme.headlineMedium?.copyWith(
      fontWeight: FontWeight.w700,
      color: cores.primary,
    ),
  );
  final cantos = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(raio),
  );
  return base.copyWith(
    textTheme: textos,
    scaffoldBackgroundColor: cores.surfaceContainerLowest,
    appBarTheme: AppBarTheme(
      backgroundColor: cores.primary,
      foregroundColor: cores.onPrimary,
      titleTextStyle: textos.titleLarge?.copyWith(
        color: cores.onPrimary,
      ),
    ),
    navigationRailTheme: NavigationRailThemeData(
      backgroundColor: cores.surfaceContainerLow,
      indicatorColor: cores.primaryContainer,
      selectedLabelTextStyle: textos.labelMedium?.copyWith(
        color: cores.primary,
        fontWeight: FontWeight.w700,
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      color: cores.surfaceContainerLow,
      shape: cantos,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(shape: cantos),
    ),
    dialogTheme: DialogThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(28),
      ),
    ),
    dividerTheme: DividerThemeData(
      color: cores.outlineVariant,
      space: 1,
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      width: 560,
      shape: cantos,
    ),
  );
}
