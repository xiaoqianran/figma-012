import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'data/repositories/static_app_config_repository.dart';
import 'domain/repositories/app_config_repository.dart';
import 'presentation/home/home_controller.dart';

/// Root application widget: config → theme + router.
class Figma012App extends StatefulWidget {
  const Figma012App({
    super.key,
    this.router,
    this.configRepository,
    this.homeController,
  });

  /// Optional injected router for tests.
  final GoRouter? router;

  /// Optional repository override (defaults to static Figma-bridged values).
  final AppConfigRepository? configRepository;

  /// Optional controller override for tests.
  final HomeController? homeController;

  @override
  State<Figma012App> createState() => _Figma012AppState();
}

class _Figma012AppState extends State<Figma012App> {
  late final AppConfigRepository _repository =
      widget.configRepository ?? const StaticAppConfigRepository();
  late final HomeController _homeController =
      widget.homeController ?? HomeController(_repository);
  late final GoRouter _router =
      widget.router ?? createAppRouter(homeController: _homeController);

  @override
  void dispose() {
    if (widget.homeController == null) {
      _homeController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final seed = Color(_homeController.config.seedColorArgb);

    return MaterialApp.router(
      title: _homeController.config.appTitle,
      theme: AppTheme.light(seedColor: seed),
      darkTheme: AppTheme.dark(seedColor: seed),
      themeMode: ThemeMode.system,
      routerConfig: _router,
    );
  }
}
