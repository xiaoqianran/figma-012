import '../../domain/entities/app_config.dart';
import '../../domain/repositories/app_config_repository.dart';
import '../../domain/services/seed_color_parser.dart';

/// Static scaffold config bridged from observed Figma paint style Brand/Royalblue.
///
/// Values are frozen at authoring time (MCP read); live MCP is not called at
/// runtime from Flutter.
class StaticAppConfigRepository implements AppConfigRepository {
  const StaticAppConfigRepository();

  /// Mid-stop approximation of Figma style `Brand/Royalblue`.
  static const String brandRoyalblueHex = '#246CF9';

  static const String defaultFigmaFileName =
      'Cryptolly - Cryptocurrency Landingpage & Dashboard Starter Kit';

  @override
  AppConfig load() {
    final seed = SeedColorParser.parseArgb(brandRoyalblueHex);
    final opaque = SeedColorParser.ensureOpaque(seed ?? 0xFF246CF9);

    return AppConfig(
      appTitle: 'figma-012',
      designSourceName: defaultFigmaFileName,
      seedColorArgb: opaque,
      tagline: 'Material 3 · go_router · Figma MCP ready',
    );
  }
}
