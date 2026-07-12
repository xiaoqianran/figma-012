import '../../domain/services/seed_color_parser.dart';

/// Maps Figma-normalized paint channel values (0..1) to ARGB ints.
abstract final class FigmaPaintMapper {
  /// Converts solid paint channels to 0xAARRGGBB.
  ///
  /// [r], [g], [b], [a] are Figma floats in 0..1. Out-of-range values are
  /// clamped. Returns null if channels are non-finite.
  static int? solidToArgb({
    required double r,
    required double g,
    required double b,
    double a = 1,
  }) {
    if (!_finite(r) || !_finite(g) || !_finite(b) || !_finite(a)) {
      return null;
    }

    final aa = _channel(a);
    final rr = _channel(r);
    final gg = _channel(g);
    final bb = _channel(b);
    return (aa << 24) | (rr << 16) | (gg << 8) | bb;
  }

  /// Prefer catalog hex when available; otherwise map solid channels.
  static int resolveSeed({
    String? catalogHex,
    double? r,
    double? g,
    double? b,
    double a = 1,
    int fallbackArgb = 0xFF246CF9,
  }) {
    if (catalogHex != null) {
      final parsed = SeedColorParser.parseArgb(catalogHex);
      if (parsed != null) {
        return SeedColorParser.ensureOpaque(parsed);
      }
    }

    if (r != null && g != null && b != null) {
      final fromChannels = solidToArgb(r: r, g: g, b: b, a: a);
      if (fromChannels != null) {
        return SeedColorParser.ensureOpaque(fromChannels);
      }
    }

    return SeedColorParser.ensureOpaque(fallbackArgb);
  }

  static bool _finite(double v) => v.isFinite;

  static int _channel(double v) {
    final clamped = v.clamp(0.0, 1.0);
    return (clamped * 255).round();
  }
}
