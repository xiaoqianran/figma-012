import 'package:flutter/foundation.dart';

import '../../domain/entities/app_config.dart';
import '../../domain/repositories/app_config_repository.dart';

/// Holds shell home state via [ValueNotifier] (no Riverpod/GetX/Bloc).
class HomeController {
  HomeController(this._repository) {
    _config = ValueNotifier<AppConfig>(_repository.load());
  }

  final AppConfigRepository _repository;
  late final ValueNotifier<AppConfig> _config;

  ValueListenable<AppConfig> get configListenable => _config;

  AppConfig get config => _config.value;

  /// Reloads configuration from the repository.
  void refresh() {
    _config.value = _repository.load();
  }

  void dispose() {
    _config.dispose();
  }
}
