import '../../domain/entities/market_asset.dart';

/// Market rows frozen from Figma Landing Page V3 (`scan_text_nodes` on 117:0).
class StaticMarketRepository {
  const StaticMarketRepository();

  List<MarketAsset> loadAssets() {
    return const [
      MarketAsset(
        symbol: 'BTC',
        name: 'Bitcoin',
        priceLabel: 'USD 53,260.20',
        changePercent: '0.25%',
      ),
      MarketAsset(
        symbol: 'ETH',
        name: 'Ethereum',
        priceLabel: 'USD 1,643.80',
        changePercent: '4.51%',
      ),
      MarketAsset(
        symbol: 'BNB',
        name: 'Binance Coin',
        priceLabel: 'USD 247.72',
        changePercent: '2.43%',
      ),
      MarketAsset(
        symbol: 'XRP',
        name: 'XRP',
        priceLabel: 'USD 0.5657',
        changePercent: '2.42%',
      ),
      MarketAsset(
        symbol: 'USDT',
        name: 'Tether',
        priceLabel: 'USD 0.9999',
        changePercent: '0.40%',
      ),
      MarketAsset(
        symbol: 'ACT',
        name: 'Achain',
        priceLabel: 'USD 40,355.12',
        changePercent: '0.05%',
      ),
      MarketAsset(
        symbol: 'OGN',
        name: 'Origin Protocol',
        priceLabel: 'USD 3,152.93',
        changePercent: '0.22%',
      ),
    ];
  }
}
