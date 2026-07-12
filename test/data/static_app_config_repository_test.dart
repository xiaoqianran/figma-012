import 'package:figma_012/data/repositories/static_app_config_repository.dart';
import 'package:figma_012/domain/services/seed_color_parser.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('StaticAppConfigRepository loads Cryptolly brand seed', () {
    const repo = StaticAppConfigRepository();
    final config = repo.load();

    expect(config.appTitle, 'figma-012');
    expect(
      config.designSourceName,
      StaticAppConfigRepository.defaultFigmaFileName,
    );
    expect(
      config.seedColorArgb,
      SeedColorParser.parseArgb(StaticAppConfigRepository.brandRoyalblueHex),
    );
    expect(config.tagline, isNotEmpty);
  });
}
