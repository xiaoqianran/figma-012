import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'cryptolly_colors.dart';

/// App-wide themes aligned with Cryptolly Landing (dark-first).
abstract final class AppTheme {
  static const Color brandSeed = CryptollyColors.brandRoyalblue;

  static ThemeData light({Color seedColor = brandSeed}) {
    return _build(
      seedColor: seedColor,
      brightness: Brightness.light,
      surface: CryptollyColors.grey0,
      onSurface: CryptollyColors.darkerGrey,
    );
  }

  static ThemeData dark({Color seedColor = brandSeed}) {
    return _build(
      seedColor: seedColor,
      brightness: Brightness.dark,
      surface: CryptollyColors.darkerGrey,
      onSurface: CryptollyColors.grey0,
    );
  }

  static ThemeData _build({
    required Color seedColor,
    required Brightness brightness,
    required Color surface,
    required Color onSurface,
  }) {
    final baseScheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: brightness,
    );
    final colorScheme = baseScheme.copyWith(
      primary: CryptollyColors.brandRoyalblue,
      secondary: CryptollyColors.accentGreen,
      surface: surface,
      onSurface: onSurface,
      onPrimary: CryptollyColors.grey0,
    );

    final textTheme = GoogleFonts.interTextTheme(
      ThemeData(brightness: brightness).textTheme,
    ).apply(
      bodyColor: onSurface,
      displayColor: onSurface,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: surface,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: onSurface,
        elevation: 0,
        centerTitle: false,
      ),
    );
  }
}
