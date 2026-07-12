/// One row in the Cryptolly market table (Landing Page V3).
class MarketAsset {
  const MarketAsset({
    required this.symbol,
    required this.name,
    required this.priceLabel,
    required this.changePercent,
    this.changePositive = true,
  });

  final String symbol;
  final String name;
  final String priceLabel;
  final String changePercent;
  final bool changePositive;
}
