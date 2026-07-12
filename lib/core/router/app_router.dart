import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../presentation/home/home_controller.dart';
import '../../presentation/landing/landing_page.dart';

/// Central route table. Presentation pages are leaf widgets only.
abstract final class AppRoutes {
  static const home = '/';
}

GoRouter createAppRouter({
  required HomeController homeController,
  String initialLocation = AppRoutes.home,
}) {
  return GoRouter(
    initialLocation: initialLocation,
    routes: [
      GoRoute(
        path: AppRoutes.home,
        name: 'home',
        builder: (BuildContext context, GoRouterState state) {
          return LandingPage(controller: homeController);
        },
      ),
    ],
  );
}
