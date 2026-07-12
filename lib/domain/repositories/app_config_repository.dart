import '../entities/app_config.dart';

/// Port for loading app configuration (data layer implements).
abstract class AppConfigRepository {
  /// Returns the active configuration (sync scaffold; async-ready later).
  AppConfig load();
}
