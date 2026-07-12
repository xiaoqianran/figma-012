/// Pure helpers for ARGB seed colors used by theme wiring.
///
/// Kept free of Flutter so unit tests run without pumping widgets.
abstract final class SeedColorParser {
  /// Accepts `0xAARRGGBB` / `0xRRGGBB` / `#RRGGBB` / `#AARRGGBB`.
  ///
  /// Returns null when the input is not a valid hex color string.
  static int? parseArgb(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      return null;
    }

    var hex = trimmed;
    if (hex.startsWith('#')) {
      hex = hex.substring(1);
    } else if (hex.toLowerCase().startsWith('0x')) {
      hex = hex.substring(2);
    }

    if (hex.length == 6) {
      hex = 'FF$hex';
    }
    if (hex.length != 8) {
      return null;
    }

    return int.tryParse(hex, radix: 16);
  }

  /// Ensures full opacity if only RGB was provided via int without alpha.
  static int ensureOpaque(int argbOrRgb) {
    if (argbOrRgb <= 0xFFFFFF) {
      return 0xFF000000 | argbOrRgb;
    }
    return argbOrRgb;
  }
}
