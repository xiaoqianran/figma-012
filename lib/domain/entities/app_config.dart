/// Immutable app configuration resolved for presentation.
class AppConfig {
  const AppConfig({
    required this.appTitle,
    required this.designSourceName,
    required this.seedColorArgb,
    this.tagline = '',
  });

  /// Material / window title.
  final String appTitle;

  /// Observed Figma file name (or local fallback label).
  final String designSourceName;

  /// ARGB seed for [ColorScheme.fromSeed], e.g. 0xFF246CF9.
  final int seedColorArgb;

  /// Short marketing line for the shell home.
  final String tagline;

  @override
  bool operator ==(Object other) {
    return other is AppConfig &&
        other.appTitle == appTitle &&
        other.designSourceName == designSourceName &&
        other.seedColorArgb == seedColorArgb &&
        other.tagline == tagline;
  }

  @override
  int get hashCode => Object.hash(
        appTitle,
        designSourceName,
        seedColorArgb,
        tagline,
      );
}
