import 'package:flutter_test/flutter_test.dart';
import 'package:figma_012/app.dart';
import 'package:figma_012/data/repositories/static_app_config_repository.dart';

void main() {
  testWidgets('Figma012App mounts home shell from AppConfig', (
    WidgetTester tester,
  ) async {
    const repo = StaticAppConfigRepository();
    final expected = repo.load();

    await tester.pumpWidget(const Figma012App());
    await tester.pumpAndSettle();

    expect(find.text(expected.appTitle), findsOneWidget);
    expect(find.text(expected.tagline), findsOneWidget);
    expect(find.text(expected.designSourceName), findsOneWidget);
    expect(find.text('Cryptolly shell'), findsOneWidget);
  });
}
