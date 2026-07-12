import '../../domain/entities/app_config.dart';
import '../../domain/repositories/app_config_repository.dart';
import '../figma/figma_token_catalog.dart';
import '../mappers/figma_paint_mapper.dart';

/// Static scaffold config bridged from observed Figma paint styles.
///
/// Values are frozen at authoring time (MCP R0 read); live MCP is not called
/// at runtime from Flutter.
class StaticAppConfigRepository implements AppConfigRepository {
  const StaticAppConfigRepository();

  /// Mid-stop approximation of Figma style `Brand/Royalblue`.
  static const String brandRoyalblueHex = FigmaTokenCatalog.brandRoyalblueHex;

  static const String defaultFigmaFileName = FigmaTokenCatalog.fileName;

  @override
  AppConfig load() {
    final seed = FigmaPaintMapper.resolveSeed(
      catalogHex: FigmaTokenCatalog.brandRoyalblueHex,
      // Brand/Royalblue gradient mid stop channels (observed).
      r: 0.1405903697013855,
      g: 0.4246559143066406,
      b: 0.9760763049125672,
    );

    return AppConfig(
      appTitle: 'figma-012',
      designSourceName: defaultFigmaFileName,
      seedColorArgb: seed,
      tagline: 'Material 3 · go_router · Figma MCP ready',
    );
  }
}
