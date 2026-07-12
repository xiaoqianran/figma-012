import 'package:figma_012/data/mappers/figma_paint_mapper.dart';
import 'package:figma_012/domain/services/seed_color_parser.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('FigmaPaintMapper.solidToArgb', () {
    test('maps Brand/Royalblue mid channels to ARGB', () {
      final argb = FigmaPaintMapper.solidToArgb(
        r: 0.1405903697013855,
        g: 0.4246559143066406,
        b: 0.9760763049125672,
      );

      expect(argb, isNotNull);
      // r*255≈36, g*255≈108, b*255≈249 → 0xFF246CF9
      expect(argb, 0xFF246CF9);
    });

    test('clamps out-of-range channels', () {
      expect(
        FigmaPaintMapper.solidToArgb(r: 2, g: -1, b: 0.5),
        0xFFFF0080,
      );
    });

    test('returns null for NaN', () {
      expect(
        FigmaPaintMapper.solidToArgb(r: double.nan, g: 0, b: 0),
        isNull,
      );
    });
  });

  group('FigmaPaintMapper.resolveSeed', () {
    test('prefers catalog hex over channels', () {
      final seed = FigmaPaintMapper.resolveSeed(
        catalogHex: '#112233',
        r: 1,
        g: 0,
        b: 0,
      );
      expect(seed, SeedColorParser.parseArgb('#112233'));
    });

    test('falls back to channels when hex missing', () {
      final seed = FigmaPaintMapper.resolveSeed(r: 1, g: 0, b: 0);
      expect(seed, 0xFFFF0000);
    });
  });
}
