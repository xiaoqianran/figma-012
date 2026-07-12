import 'package:flutter_test/flutter_test.dart';
import 'package:figma_012/app.dart';
import 'package:figma_012/data/repositories/static_market_repository.dart';

void main() {
  testWidgets('Figma012App mounts Cryptolly landing from Figma copy', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const Figma012App());
    // google_fonts may schedule async font loads; settle with timeout fallback
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Cryptolly.'), findsWidgets);
    expect(
      find.text('A trusted and secure cryptocurrency exchange.'),
      findsOneWidget,
    );
    expect(find.text('Get Started'), findsWidgets);
    expect(find.text('BTC'), findsOneWidget);
    expect(find.text('Bitcoin'), findsOneWidget);

    final assets = const StaticMarketRepository().loadAssets();
    expect(find.text(assets.first.priceLabel), findsOneWidget);
  });
}
