import 'package:flutter/material.dart';

/// The Ryovx palette, as used by the company's other Android apps: deep ink,
/// teal in daylight and cyan at night.
abstract final class BrandColours {
  static const Color teal = Color(0xFF087A80);
  static const Color cyan = Color(0xFF19E1E1);
  static const Color ink = Color(0xFF05080A);
  static const Color mist = Color(0xFFF1F8F8);
  static const Color slate = Color(0xFF101C1C);
  static const Color danger = Color(0xFFFF5A5A);
}

abstract final class AppTheme {
  static const String fontFamily = 'PlexArabic';
  static const String monoFamily = 'PlexMono';

  static ThemeData get light => _build(Brightness.light);

  static ThemeData get dark => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final scheme = ColorScheme.fromSeed(seedColor: BrandColours.teal, brightness: brightness).copyWith(
      primary: isDark ? BrandColours.cyan : BrandColours.teal,
      onPrimary: isDark ? const Color(0xFF00201F) : Colors.white,
      secondary: isDark ? BrandColours.teal : BrandColours.teal,
      onSecondary: Colors.white,
      surface: isDark ? BrandColours.ink : BrandColours.mist,
      onSurface: isDark ? const Color(0xFFE6F2F2) : const Color(0xFF0F1A1A),
      surfaceContainerHighest: isDark ? BrandColours.slate : Colors.white,
      surfaceContainerHigh: isDark ? const Color(0xFF0B1414) : const Color(0xFFE8F2F2),
      error: BrandColours.danger,
      onError: Colors.white,
      outlineVariant: isDark ? const Color(0xFF223436) : const Color(0xFFD3E4E4),
    );

    final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      fontFamily: fontFamily,
      scaffoldBackgroundColor: scheme.surface,
      visualDensity: VisualDensity.standard,
    );

    final textTheme = base.textTheme.apply(fontFamily: fontFamily).copyWith(
          displaySmall: base.textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w600, letterSpacing: -0.4),
          headlineSmall: base.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w600),
          titleLarge: base.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
          titleMedium: base.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500),
          bodyLarge: base.textTheme.bodyLarge?.copyWith(height: 1.6),
          bodyMedium: base.textTheme.bodyMedium?.copyWith(height: 1.6),
          bodySmall: base.textTheme.bodySmall?.copyWith(height: 1.5),
          labelLarge: base.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w500),
        );

    return base.copyWith(
      textTheme: textTheme,
      splashFactory: InkSparkle.splashFactory,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge?.copyWith(color: scheme.onSurface),
        iconTheme: IconThemeData(color: scheme.onSurface),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 52),
          padding: const EdgeInsets.symmetric(horizontal: 22),
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(16))),
          textStyle: textTheme.labelLarge?.copyWith(fontSize: 15, fontWeight: FontWeight.w600),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 52),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          side: BorderSide(color: scheme.outlineVariant),
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(16))),
          textStyle: textTheme.labelLarge?.copyWith(fontSize: 15),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(textStyle: textTheme.labelLarge?.copyWith(fontSize: 15)),
      ),
      listTileTheme: ListTileThemeData(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
        titleTextStyle: textTheme.titleMedium?.copyWith(color: scheme.onSurface),
        subtitleTextStyle: textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
      ),
      dividerTheme: DividerThemeData(color: scheme.outlineVariant, thickness: 1, space: 1),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(14))),
        contentTextStyle: textTheme.bodyMedium?.copyWith(color: scheme.onInverseSurface),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) => states.contains(WidgetState.selected) ? scheme.onPrimary : null),
        trackColor: WidgetStateProperty.resolveWith((states) => states.contains(WidgetState.selected) ? scheme.primary : null),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: scheme.surfaceContainerHighest,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(24))),
        titleTextStyle: textTheme.titleLarge?.copyWith(color: scheme.onSurface),
        contentTextStyle: textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
      ),
    );
  }
}
