import 'package:material_ui/material_ui.dart';

class AppTheme {
  static const navy = Color(0xFF0B1C38);
  static const royal = Color(0xFF245FC2);
  static const blue = royal;
  static const gold = Color(0xFFD8B45F);
  static const canvas = Color(0xFFF5F7FB);
  static const ink = Color(0xFF18263D);
  static const muted = Color(0xFF76849A);
  static const border = Color(0xFFE3E9F2);
  static const success = Color(0xFF21845A);
  static const warning = Color(0xFFA66A0A);
  static const danger = Color(0xFFB83C4A);

  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: royal,
      primary: royal,
      surface: Colors.white,
    );
    return _build(scheme, canvas, ink, muted, border, Brightness.light);
  }

  static ThemeData get dark {
    final scheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF8BB3FF),
      brightness: Brightness.dark,
      surface: const Color(0xFF172437),
    );
    return _build(
      scheme,
      const Color(0xFF0D1726),
      const Color(0xFFF0F4FA),
      const Color(0xFFACB9CC),
      const Color(0xFF2A3B51),
      Brightness.dark,
    );
  }

  static ThemeData _build(
    ColorScheme scheme,
    Color canvasColor,
    Color textColor,
    Color secondaryText,
    Color outline,
    Brightness brightness,
  ) =>
      ThemeData(
        useMaterial3: true,
        brightness: brightness,
        colorScheme: scheme,
        scaffoldBackgroundColor: canvasColor,
        fontFamily: 'Arial',
        visualDensity: VisualDensity.standard,
        appBarTheme: AppBarTheme(
          backgroundColor: scheme.surface,
          foregroundColor: textColor,
          elevation: 0,
          centerTitle: false,
        ),
        textTheme: ThemeData(brightness: brightness).textTheme.apply(
              bodyColor: textColor,
              displayColor: textColor,
              fontFamily: 'Arial',
            ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: scheme.surface,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          labelStyle: TextStyle(color: secondaryText),
          hintStyle: TextStyle(color: secondaryText),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(13),
            borderSide: BorderSide(color: outline),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(13),
            borderSide: BorderSide(color: outline),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(13),
            borderSide: BorderSide(color: scheme.primary, width: 1.5),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(13),
            borderSide: const BorderSide(color: danger),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(13),
            borderSide: const BorderSide(color: danger, width: 1.5),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            minimumSize: const Size(48, 48),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
            textStyle:
                const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(48, 48),
            side: BorderSide(color: outline),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
          ),
        ),
        cardTheme: CardThemeData(
          color: scheme.surface,
          elevation: 0,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: BorderSide(color: outline),
          ),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: scheme.surface,
          indicatorColor: scheme.primary.withValues(alpha: .12),
          height: 72,
          labelTextStyle: WidgetStateProperty.resolveWith((states) => TextStyle(
              color: states.contains(WidgetState.selected)
                  ? scheme.primary
                  : secondaryText,
              fontSize: 11,
              fontWeight: states.contains(WidgetState.selected)
                  ? FontWeight.w700
                  : FontWeight.w500)),
        ),
      );
}
