import 'package:flutter_test/flutter_test.dart';
import 'package:figma_012/app.dart';
import 'package:figma_012/presentation/home/home_page.dart';

void main() {
  testWidgets('Figma012App mounts home shell', (WidgetTester tester) async {
    await tester.pumpWidget(const Figma012App());
    await tester.pumpAndSettle();

    expect(find.text(HomePage.title), findsOneWidget);
    expect(find.text(HomePage.headline), findsOneWidget);
    expect(find.text(HomePage.subtitle), findsOneWidget);
  });
}
