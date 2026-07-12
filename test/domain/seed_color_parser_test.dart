import 'package:figma_012/domain/services/seed_color_parser.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('SeedColorParser.parseArgb', () {
    test('parses #RRGGBB with full opacity', () {
      expect(SeedColorParser.parseArgb('#246CF9'), 0xFF246CF9);
    });

    test('parses 0xAARRGGBB', () {
      expect(SeedColorParser.parseArgb('0xFF246CF9'), 0xFF246CF9);
    });

    test('parses bare RRGGBB', () {
      expect(SeedColorParser.parseArgb('246CF9'), 0xFF246CF9);
    });

    test('returns null for invalid input', () {
      expect(SeedColorParser.parseArgb(''), isNull);
      expect(SeedColorParser.parseArgb('xyz'), isNull);
      expect(SeedColorParser.parseArgb('#12'), isNull);
    });
  });

  group('SeedColorParser.ensureOpaque', () {
    test('adds alpha to RGB-only ints', () {
      expect(SeedColorParser.ensureOpaque(0x246CF9), 0xFF246CF9);
    });

    test('keeps existing alpha', () {
      expect(SeedColorParser.ensureOpaque(0x80246CF9), 0x80246CF9);
    });
  });
}
