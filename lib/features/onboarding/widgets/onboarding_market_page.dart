import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';
import 'package:home_lens/features/onboarding/widgets/onboarding_glass_bottom_bar.dart';
import 'package:home_lens/features/onboarding/widgets/onboarding_trending_districts_card.dart';

class OnboardingMarketPage extends StatelessWidget {
  const OnboardingMarketPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      physics: AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
      padding: EdgeInsets.only(bottom: OnboardingGlassBottomBar.reservedHeight),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          OnboardingTrendingDistrictsCard(),
          SizedBox(height: 24),
          Align(alignment: Alignment.centerLeft, child: _MarketBadge()),
          SizedBox(height: 16),
          _MarketHeading(),
          SizedBox(height: 8),
          _MarketSubtitle(),
          SizedBox(height: 16),
          _MarketHighlightList(),
          SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _MarketBadge extends StatelessWidget {
  const _MarketBadge();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.onPrimaryContainer,
      borderRadius: 999,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomContainer(
            width: 0.015,
            height: 0.007,
            color: colorScheme.primaryContainer,
            shape: BoxShape.circle,
          ),
          const SizedBox(width: 6),
          Text(
            LocaleKeys.onboardingMarketBadge.tr(),
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.primaryContainer,
              letterSpacing: 1.4,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _MarketHeading extends StatelessWidget {
  const _MarketHeading();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Text.rich(
      TextSpan(
        style: textTheme.headlineLarge?.copyWith(
          color: colorScheme.onSurface,
          fontWeight: FontWeight.w700,
        ),
        children: [
          TextSpan(text: LocaleKeys.onboardingMarketHeading.tr()),
          TextSpan(
            text: LocaleKeys.onboardingMarketHeadingAccent.tr(),
            style: TextStyle(
              color: colorScheme.primaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _MarketSubtitle extends StatelessWidget {
  const _MarketSubtitle();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Text(
      LocaleKeys.onboardingMarketSubtitle.tr(),
      style: textTheme.bodyMedium?.copyWith(
        color: colorScheme.onSurfaceVariant,
      ),
    );
  }
}

class _MarketHighlightList extends StatelessWidget {
  const _MarketHighlightList();

  static const _items = [
    _MarketHighlightData(
      icon: Icons.local_fire_department,
      labelKey: LocaleKeys.onboardingMarketHotNeighborhoods,
      iconColorSource: _HighlightColor.secondary,
    ),
    _MarketHighlightData(
      icon: Icons.ssid_chart,
      labelKey: LocaleKeys.onboardingMarketPriceChanges,
      iconColorSource: _HighlightColor.primary,
    ),
    _MarketHighlightData(
      icon: Icons.query_stats,
      labelKey: LocaleKeys.onboardingMarketProTrends,
      iconColorSource: _HighlightColor.tertiary,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var index = 0; index < _items.length; index++) ...[
          if (index > 0) const SizedBox(height: 8),
          _MarketHighlightRow(data: _items[index]),
        ],
      ],
    );
  }
}

enum _HighlightColor { secondary, primary, tertiary }

class _MarketHighlightData {
  const _MarketHighlightData({
    required this.icon,
    required this.labelKey,
    required this.iconColorSource,
  });

  final IconData icon;
  final String labelKey;
  final _HighlightColor iconColorSource;
}

class _MarketHighlightRow extends StatelessWidget {
  const _MarketHighlightRow({required this.data});

  final _MarketHighlightData data;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final iconColor = switch (data.iconColorSource) {
      _HighlightColor.secondary => colorScheme.secondary,
      _HighlightColor.primary => colorScheme.primaryContainer,
      _HighlightColor.tertiary => colorScheme.tertiaryContainer,
    };

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLow,
      borderRadius: 12,
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          CustomContainer(
            width: 0.102,
            height: 0.047,
            color: colorScheme.surfaceContainer,
            borderRadius: 8,
            alignment: Alignment.center,
            child: Icon(data.icon, size: 20, color: iconColor),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              data.labelKey.tr(),
              style: textTheme.labelLarge?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
