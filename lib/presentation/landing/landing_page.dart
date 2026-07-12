import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/theme/cryptolly_colors.dart';
import '../../data/repositories/static_market_repository.dart';
import '../../domain/entities/market_asset.dart';
import '../home/home_controller.dart';

/// Cryptolly Landing Page V3 — copy & tokens from Figma MCP (frame `117:0`).
class LandingPage extends StatelessWidget {
  const LandingPage({
    super.key,
    required this.controller,
    this.marketRepository = const StaticMarketRepository(),
  });

  final HomeController controller;
  final StaticMarketRepository marketRepository;

  @override
  Widget build(BuildContext context) {
    final assets = marketRepository.loadAssets();
    final width = MediaQuery.sizeOf(context).width;
    final isCompact = width < 900;

    return Scaffold(
      backgroundColor: CryptollyColors.darkerGrey,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: _HeroSection(isCompact: isCompact),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: _MarketSection(assets: assets, isCompact: isCompact),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 72)),
          const SliverToBoxAdapter(child: _TrustedPlatformSection()),
          const SliverToBoxAdapter(child: SizedBox(height: 72)),
          const SliverToBoxAdapter(child: _InstantBuySection()),
          const SliverToBoxAdapter(child: SizedBox(height: 72)),
          const SliverToBoxAdapter(child: _StatsSection()),
          const SliverToBoxAdapter(child: SizedBox(height: 72)),
          const SliverToBoxAdapter(child: _WhyUsSection()),
          const SliverToBoxAdapter(child: SizedBox(height: 72)),
          const SliverToBoxAdapter(child: _AppPromoSection()),
          const SliverToBoxAdapter(child: SizedBox(height: 72)),
          const SliverToBoxAdapter(child: _RewardsCtaSection()),
          const SliverToBoxAdapter(child: _FooterSection()),
        ],
      ),
    );
  }
}

class _ContentWidth extends StatelessWidget {
  const _ContentWidth({required this.child, this.maxWidth = 1110});

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: child,
        ),
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection({required this.isCompact});

  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(0, -0.6),
          radius: 1.2,
          colors: [
            Color(0xFF0A1A4A),
            CryptollyColors.darkerGrey,
          ],
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 16),
          _NavBar(isCompact: isCompact),
          Padding(
            padding: EdgeInsets.fromLTRB(20, isCompact ? 48 : 80, 20, 48),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Column(
                children: [
                  Text(
                    'A trusted and secure cryptocurrency exchange.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.sora(
                      fontSize: isCompact ? 34 : 56,
                      fontWeight: FontWeight.w700,
                      height: 1.1,
                      color: CryptollyColors.grey0,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Your guide to the world of an open financial system. '
                    'Get started with the easiest and most secure platform '
                    'to buy and trade cryptocurrency.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      height: 1.5,
                      color: CryptollyColors.grey20,
                    ),
                  ),
                  const SizedBox(height: 32),
                  const _EmailCta(
                    hint: 'Enter your email address',
                    buttonLabel: 'Get Started',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavBar extends StatelessWidget {
  const _NavBar({required this.isCompact});

  final bool isCompact;

  static const menu = ['Exchange', 'Pricing', 'Wallet', 'Company', 'Blog'];

  @override
  Widget build(BuildContext context) {
    return _ContentWidth(
      maxWidth: 1110,
      child: isCompact
          ? Row(
              children: [
                const _Logo(),
                const Spacer(),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.menu, color: CryptollyColors.grey0),
                ),
              ],
            )
          : Row(
              children: [
                const _Logo(),
                const Spacer(),
                for (final item in menu) ...[
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      item,
                      style: GoogleFonts.inter(
                        color: CryptollyColors.grey0,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: CryptollyColors.grey0,
                    side: const BorderSide(color: CryptollyColors.grey0),
                    shape: const StadiumBorder(),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                  ),
                  child: Text(
                    'Sign In',
                    style: GoogleFonts.inter(fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(width: 12),
                FilledButton(
                  onPressed: () {},
                  style: FilledButton.styleFrom(
                    backgroundColor: CryptollyColors.brandRoyalblue,
                    foregroundColor: CryptollyColors.grey0,
                    shape: const StadiumBorder(),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                  ),
                  child: Text(
                    'Get Started',
                    style: GoogleFonts.inter(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: const BoxDecoration(
            color: CryptollyColors.grey0,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Container(
              width: 14,
              height: 14,
              decoration: const BoxDecoration(
                color: CryptollyColors.accentGreen,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          'Cryptolly.',
          style: GoogleFonts.sora(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: CryptollyColors.grey0,
          ),
        ),
      ],
    );
  }
}

class _EmailCta extends StatelessWidget {
  const _EmailCta({
    required this.hint,
    required this.buttonLabel,
    this.dense = false,
  });

  final String hint;
  final String buttonLabel;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 615),
      padding: EdgeInsets.all(dense ? 6 : 8),
      decoration: BoxDecoration(
        color: CryptollyColors.darkTransparent,
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: CryptollyColors.grey80),
      ),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                style: GoogleFonts.inter(
                  color: CryptollyColors.grey0,
                  fontSize: dense ? 14 : 18,
                ),
                decoration: InputDecoration(
                  isDense: true,
                  border: InputBorder.none,
                  hintText: hint,
                  hintStyle: GoogleFonts.inter(
                    color: CryptollyColors.grey60,
                    fontSize: dense ? 14 : 18,
                  ),
                ),
              ),
            ),
          ),
          FilledButton(
            onPressed: () {},
            style: FilledButton.styleFrom(
              backgroundColor: CryptollyColors.brandRoyalblue,
              foregroundColor: CryptollyColors.grey0,
              shape: const StadiumBorder(),
              padding: EdgeInsets.symmetric(
                horizontal: dense ? 20 : 32,
                vertical: dense ? 12 : 18,
              ),
            ),
            child: Text(
              buttonLabel,
              style: GoogleFonts.inter(
                fontWeight: FontWeight.w600,
                fontSize: dense ? 14 : 18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MarketSection extends StatelessWidget {
  const _MarketSection({
    required this.assets,
    required this.isCompact,
  });

  final List<MarketAsset> assets;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    return _ContentWidth(
      maxWidth: 1038,
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: CryptollyColors.darkTransparent,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: CryptollyColors.grey80.withValues(alpha: 0.5)),
            ),
            child: Column(
              children: [
                if (!isCompact)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 20, 24, 8),
                    child: Row(
                      children: [
                        _header('Assets', flex: 3),
                        _header('Last price', flex: 2),
                        _header('Change', flex: 1),
                        _header('Chart', flex: 2),
                        _header('Trade', flex: 1, align: TextAlign.right),
                      ],
                    ),
                  ),
                for (var i = 0; i < assets.length; i++) ...[
                  if (i > 0)
                    const Divider(
                      height: 1,
                      color: CryptollyColors.grey80,
                    ),
                  _MarketRow(asset: assets[i], isCompact: isCompact),
                ],
              ],
            ),
          ),
          const SizedBox(height: 24),
          TextButton.icon(
            onPressed: () {},
            iconAlignment: IconAlignment.end,
            icon: const Icon(
              Icons.arrow_forward,
              color: CryptollyColors.grey0,
              size: 18,
            ),
            label: Text(
              'View more prices',
              style: GoogleFonts.inter(
                color: CryptollyColors.grey0,
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _header(String label, {int flex = 1, TextAlign align = TextAlign.left}) {
    return Expanded(
      flex: flex,
      child: Text(
        label,
        textAlign: align,
        style: GoogleFonts.inter(
          color: CryptollyColors.grey60,
          fontSize: 16,
        ),
      ),
    );
  }
}

class _MarketRow extends StatelessWidget {
  const _MarketRow({required this.asset, required this.isCompact});

  final MarketAsset asset;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    final changeColor = asset.changePositive
        ? CryptollyColors.accentGreen
        : CryptollyColors.accentOrange;

    if (isCompact) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    asset.symbol,
                    style: GoogleFonts.inter(
                      color: CryptollyColors.grey0,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    asset.name,
                    style: GoogleFonts.inter(
                      color: CryptollyColors.mutedLabel,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  asset.priceLabel,
                  style: GoogleFonts.inter(
                    color: CryptollyColors.grey0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  asset.changePercent,
                  style: GoogleFonts.inter(color: changeColor),
                ),
              ],
            ),
            const SizedBox(width: 12),
            _BuyButton(compact: true),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Row(
              children: [
                CircleAvatar(
                  radius: 14,
                  backgroundColor: CryptollyColors.brandRoyalblue.withValues(
                    alpha: 0.35,
                  ),
                  child: Text(
                    asset.symbol.characters.first,
                    style: GoogleFonts.inter(
                      color: CryptollyColors.grey0,
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  asset.symbol,
                  style: GoogleFonts.inter(
                    color: CryptollyColors.grey0,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  asset.name,
                  style: GoogleFonts.inter(
                    color: CryptollyColors.mutedLabel,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              asset.priceLabel,
              style: GoogleFonts.inter(
                color: CryptollyColors.grey0,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ),
          Expanded(
            child: Text(
              asset.changePercent,
              style: GoogleFonts.inter(color: changeColor, fontSize: 16),
            ),
          ),
          Expanded(
            flex: 2,
            child: SizedBox(
              height: 36,
              child: CustomPaint(
                painter: _SparklinePainter(color: changeColor),
              ),
            ),
          ),
          const Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: _BuyButton(),
            ),
          ),
        ],
      ),
    );
  }
}

class _BuyButton extends StatelessWidget {
  const _BuyButton({this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: () {},
      style: OutlinedButton.styleFrom(
        foregroundColor: CryptollyColors.grey0,
        side: const BorderSide(color: CryptollyColors.grey0),
        shape: const StadiumBorder(),
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 16 : 24,
          vertical: 12,
        ),
        minimumSize: Size.zero,
      ),
      child: Text(
        'Buy',
        style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 14),
      ),
    );
  }
}

class _SparklinePainter extends CustomPainter {
  _SparklinePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(0, size.height * 0.7)
      ..quadraticBezierTo(
        size.width * 0.25,
        size.height * 0.2,
        size.width * 0.5,
        size.height * 0.45,
      )
      ..quadraticBezierTo(
        size.width * 0.75,
        size.height * 0.85,
        size.width,
        size.height * 0.25,
      );
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _SparklinePainter oldDelegate) {
    return oldDelegate.color != color;
  }
}

class _TrustedPlatformSection extends StatelessWidget {
  const _TrustedPlatformSection();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isCompact = width < 900;

    return _ContentWidth(
      child: Column(
        children: [
          Text(
            'The most trusted cryptocurrency platform.',
            textAlign: TextAlign.center,
            style: GoogleFonts.sora(
              fontSize: isCompact ? 28 : 40,
              fontWeight: FontWeight.w700,
              color: CryptollyColors.grey0,
              height: 1.15,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Cryptolly has a variety of features that make it the best place to start trading.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 16,
              color: CryptollyColors.grey20,
            ),
          ),
          const SizedBox(height: 40),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: const [
              _FeatureCard(
                icon: Icons.pie_chart_outline,
                title: 'Portofolio Manager',
                body:
                    'Buy and sell popular digital currencies, keep track of them in the one place.',
              ),
              _FeatureCard(
                icon: Icons.lock_outline,
                title: 'Vault Protection',
                body:
                    'For added security, store your funds in a vault with time delayed withdrawals.',
              ),
              _FeatureCard(
                icon: Icons.phone_iphone,
                title: 'Mobile Apps',
                body:
                    'Stay on top of the markets with the Cryptolly app for Android or iOS.',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: CryptollyColors.darkTransparent,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: CryptollyColors.grey80),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: CryptollyColors.brandRoyalblue, size: 36),
          const SizedBox(height: 20),
          Text(
            title,
            style: GoogleFonts.sora(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: CryptollyColors.grey0,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            body,
            style: GoogleFonts.inter(
              fontSize: 16,
              height: 1.5,
              color: CryptollyColors.grey20,
            ),
          ),
        ],
      ),
    );
  }
}

class _InstantBuySection extends StatelessWidget {
  const _InstantBuySection();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isCompact = width < 900;

    final copy = Column(
      crossAxisAlignment:
          isCompact ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Text(
          'One click, instant payout with credit or debit card.',
          textAlign: isCompact ? TextAlign.center : TextAlign.left,
          style: GoogleFonts.sora(
            fontSize: isCompact ? 28 : 40,
            fontWeight: FontWeight.w700,
            color: CryptollyColors.grey0,
            height: 1.15,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Become a crypto owner in minutes using your debit or credit card '
          'and quickly purchase top cryptocurrencies.',
          textAlign: isCompact ? TextAlign.center : TextAlign.left,
          style: GoogleFonts.inter(
            fontSize: 16,
            height: 1.5,
            color: CryptollyColors.grey20,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'We accept payment with many methods:',
          style: GoogleFonts.inter(
            fontSize: 16,
            color: CryptollyColors.grey60,
          ),
        ),
      ],
    );

    final card = Container(
      width: isCompact ? double.infinity : 360,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: CryptollyColors.darkTransparent,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: CryptollyColors.grey80),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Text(
                'Buy',
                style: GoogleFonts.inter(
                  color: CryptollyColors.grey0,
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                ),
              ),
              const SizedBox(width: 16),
              Text(
                'Sell',
                style: GoogleFonts.inter(
                  color: CryptollyColors.grey60,
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            '1 BTC is roughly',
            style: GoogleFonts.inter(
              color: CryptollyColors.grey60,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '53,260.20 USD',
            style: GoogleFonts.inter(
              color: CryptollyColors.grey0,
              fontWeight: FontWeight.w600,
              fontSize: 20,
            ),
          ),
          const SizedBox(height: 16),
          _fieldRow('5000', 'USD'),
          const SizedBox(height: 12),
          _fieldRow('0.8511', 'BTC'),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () {},
            style: FilledButton.styleFrom(
              backgroundColor: CryptollyColors.brandRoyalblue,
              foregroundColor: CryptollyColors.grey0,
              shape: const StadiumBorder(),
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: Text(
              'Buy Now',
              style: GoogleFonts.inter(
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            ),
          ),
        ],
      ),
    );

    return _ContentWidth(
      child: isCompact
          ? Column(
              children: [
                copy,
                const SizedBox(height: 28),
                card,
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(child: copy),
                const SizedBox(width: 40),
                card,
              ],
            ),
    );
  }

  Widget _fieldRow(String value, String unit) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: CryptollyColors.grey100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: CryptollyColors.grey80),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.inter(
                color: CryptollyColors.grey0,
                fontSize: 18,
              ),
            ),
          ),
          Text(
            unit,
            style: GoogleFonts.inter(
              color: CryptollyColors.grey0,
              fontWeight: FontWeight.w600,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatsSection extends StatelessWidget {
  const _StatsSection();

  @override
  Widget build(BuildContext context) {
    return _ContentWidth(
      child: Wrap(
        alignment: WrapAlignment.spaceEvenly,
        spacing: 40,
        runSpacing: 32,
        children: const [
          _StatItem(value: '198+', label: 'Countries'),
          _StatItem(value: '20 million+', label: 'Traders'),
          _StatItem(value: '350+', label: 'Trading Pairs'),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      child: Column(
        children: [
          Text(
            value,
            textAlign: TextAlign.center,
            style: GoogleFonts.sora(
              fontSize: 48,
              fontWeight: FontWeight.w500,
              color: CryptollyColors.grey0,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 18,
              color: CryptollyColors.grey20,
            ),
          ),
        ],
      ),
    );
  }
}

class _WhyUsSection extends StatelessWidget {
  const _WhyUsSection();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isCompact = width < 900;

    return _ContentWidth(
      child: Column(
        children: [
          Text(
            'We are the most trusted cryptocurrency platform.',
            textAlign: TextAlign.center,
            style: GoogleFonts.sora(
              fontSize: isCompact ? 28 : 40,
              fontWeight: FontWeight.w700,
              color: CryptollyColors.grey0,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'There are a few reasons why you should choose Cryptolly as your cryptocurrency platform',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 16,
              color: CryptollyColors.grey20,
            ),
          ),
          const SizedBox(height: 36),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: const [
              _WhyCard(
                title: 'Clarity',
                body:
                    'We help you make sense of the coins, the terms, the dense charts and market changes.',
              ),
              _WhyCard(
                title: 'Confidence',
                body:
                    'Our markets are always up to date, sparking curiosity with real-world relevance.',
              ),
              _WhyCard(
                title: 'Community',
                body:
                    'We supports the crypto community, putting data in the hands which need it most.',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _WhyCard extends StatelessWidget {
  const _WhyCard({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: CryptollyColors.grey80),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.sora(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: CryptollyColors.grey0,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            body,
            style: GoogleFonts.inter(
              fontSize: 16,
              height: 1.5,
              color: CryptollyColors.grey20,
            ),
          ),
        ],
      ),
    );
  }
}

class _AppPromoSection extends StatelessWidget {
  const _AppPromoSection();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isCompact = width < 900;

    return _ContentWidth(
      child: Column(
        children: [
          Text(
            'Build your crypto portfolio anywhere.',
            textAlign: TextAlign.center,
            style: GoogleFonts.sora(
              fontSize: isCompact ? 28 : 40,
              fontWeight: FontWeight.w700,
              color: CryptollyColors.grey0,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'A powerful cryptocurrency exchange in your pocket. Buy, sell and trade crypto on the go.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 16,
              color: CryptollyColors.grey20,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Get the Cryptolly Wallet Mobile App Now!',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: CryptollyColors.grey0,
            ),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 16,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: [
              _storeChip('GET IT ON', 'Google Play', Icons.shop_outlined),
              _storeChip(
                'Download on the',
                'App Store',
                Icons.phone_iphone_outlined,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _storeChip(String top, String bottom, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: CryptollyColors.grey100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: CryptollyColors.grey80),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: CryptollyColors.grey0, size: 28),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                top,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: CryptollyColors.grey20,
                ),
              ),
              Text(
                bottom,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: CryptollyColors.grey0,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RewardsCtaSection extends StatelessWidget {
  const _RewardsCtaSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(maxWidth: 1110),
        margin: const EdgeInsets.only(bottom: 48),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 40),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(
            colors: [
              Color(0xFF1A3A8A),
              CryptollyColors.brandRoyalblue,
            ],
          ),
        ),
        child: Column(
          children: [
            Text(
              'Ready to start trading cryptocurrency?',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 20,
                color: CryptollyColors.grey20,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'New users can earn up to \$80 in crypto rewards.',
              textAlign: TextAlign.center,
              style: GoogleFonts.sora(
                fontSize: 32,
                fontWeight: FontWeight.w700,
                color: CryptollyColors.grey0,
              ),
            ),
            const SizedBox(height: 28),
            const _EmailCta(
              hint: 'Enter you email address',
              buttonLabel: 'Get Started',
              dense: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _FooterSection extends StatelessWidget {
  const _FooterSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: CryptollyColors.grey100,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      child: _ContentWidth(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _Logo(),
            const SizedBox(height: 8),
            Text(
              'Your best crypto partner.',
              style: GoogleFonts.inter(
                fontSize: 18,
                color: CryptollyColors.grey20,
              ),
            ),
            const SizedBox(height: 28),
            Text(
              'Quick Links.',
              style: GoogleFonts.sora(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: CryptollyColors.grey0,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 20,
              runSpacing: 8,
              children: [
                for (final link in [
                  'Buy/Sell',
                  'Trade Now',
                  'Pricing',
                  'Wallets',
                  'Company',
                ])
                  Text(
                    link,
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      color: CryptollyColors.grey20,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 28),
            Text(
              'Submit for updates.',
              style: GoogleFonts.sora(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: CryptollyColors.grey0,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Subscribe to get update and notify our exchange and products',
              style: GoogleFonts.inter(
                fontSize: 16,
                color: CryptollyColors.grey60,
              ),
            ),
            const SizedBox(height: 16),
            const _EmailCta(
              hint: 'Enter you email address',
              buttonLabel: 'Send',
              dense: true,
            ),
            const SizedBox(height: 32),
            const Divider(color: CryptollyColors.grey80),
            const SizedBox(height: 16),
            Wrap(
              spacing: 24,
              runSpacing: 8,
              children: [
                Text(
                  'Cryptolly ©. All rights reserved.',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    color: CryptollyColors.grey60,
                  ),
                ),
                Text(
                  'Term of Service',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    color: CryptollyColors.grey60,
                  ),
                ),
                Text(
                  'Privacy Policy',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    color: CryptollyColors.grey60,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
