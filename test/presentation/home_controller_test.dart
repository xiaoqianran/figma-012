import 'package:figma_012/data/repositories/static_app_config_repository.dart';
import 'package:figma_012/presentation/home/home_controller.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('HomeController loads config from repository', () {
    const repo = StaticAppConfigRepository();
    final controller = HomeController(repo);
    addTearDown(controller.dispose);

    expect(controller.config, repo.load());
  });

  test('HomeController.refresh reloads from repository', () {
    const repo = StaticAppConfigRepository();
    final controller = HomeController(repo);
    addTearDown(controller.dispose);

    final before = controller.config;
    controller.refresh();
    expect(controller.config, before);
    expect(controller.config.appTitle, 'figma-012');
  });
}
