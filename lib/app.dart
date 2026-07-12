import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

/// Root application widget: theme + router only.
class Figma012App extends StatefulWidget {
  const Figma012App({
    super.key,
    this.router,
  });

  /// Optional injected router for tests.
  final GoRouter? router;

  @override
  State<Figma012App> createState() => _Figma012AppState();
}

class _Figma012AppState extends State<Figma012App> {
  late final GoRouter _router = widget.router ?? createAppRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'figma-012',
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      routerConfig: _router,
    );
  }
}
