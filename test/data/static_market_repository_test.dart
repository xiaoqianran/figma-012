import 'package:figma_012/data/repositories/static_market_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('StaticMarketRepository exposes Figma Landing V3 assets', () {
    const repo = StaticMarketRepository();
    final assets = repo.loadAssets();

    expect(assets, isNotEmpty);
    expect(assets.first.symbol, 'BTC');
    expect(assets.first.priceLabel, 'USD 53,260.20');
    expect(assets.map((a) => a.symbol), containsAll(['ETH', 'BNB', 'XRP']));
  });
}
