import 'package:flutter/material.dart';

/// App-wide Material 3 themes.
///
/// Seed defaults to Cryptolly Brand/Royalblue mid-tone observed via Figma
/// paint styles (`Brand/Royalblue` ≈ #246CF9). Full token mapping lives in
/// data layer later; presentation only consumes [ThemeData].
abstract final class AppTheme {
  /// Cryptolly Brand/Royalblue (observed gradient mid stop ≈ r0.14 g0.42 b0.98).
  static const Color brandSeed = Color(0xFF246CF9);

  static ThemeData light({Color seedColor = brandSeed}) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: Brightness.light,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        centerTitle: false,
      ),
    );
  }

  static ThemeData dark({Color seedColor = brandSeed}) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: Brightness.dark,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        centerTitle: false,
      ),
    );
  }
}
