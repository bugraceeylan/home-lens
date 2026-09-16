import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class OnboardingTrendingDistrictsCard extends StatelessWidget {
  const OnboardingTrendingDistrictsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainer,
      borderRadius: 16,
      padding: const EdgeInsets.all(16),
      enableBoxShadow: true,
      shadowColor: Colors.black.withValues(alpha: 0.35),
      clipBehavior: Clip.hardEdge,
      child: const Stack(
        children: [
          Positioned(top: -40, right: -40, child: _AmbientGlow()),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [_CardHeader(), SizedBox(height: 8), _DistrictRankList()],
          ),
        ],
      ),
    );
  }
}

class _AmbientGlow extends StatelessWidget {
  const _AmbientGlow();

  @override
  Widget build(BuildContext context) {
    final glow = Theme.of(context).colorScheme.primaryContainer;

    return IgnorePointer(
      child: CustomContainer(
        width: 0.32,
        height: 0.15,
        color: glow.withValues(alpha: 0.1),
        shape: BoxShape.circle,
        customBoxShadow: [
          BoxShadow(color: glow.withValues(alpha: 0.18), blurRadius: 40),
        ],
      ),
    );
  }
}

class _CardHeader extends StatelessWidget {
  const _CardHeader();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Icon(
          Icons.local_fire_department,
          size: 20,
          color: colorScheme.secondary,
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            LocaleKeys.onboardingMarketCardTitle.tr(),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: textTheme.headlineSmall?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: 8),
        CustomContainer(
          width: null,
          height: null,
          color: colorScheme.surfaceContainerHighest,
          borderRadius: 999,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          child: Text(
            LocaleKeys.onboardingMarketThisMonth.tr(),
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
              letterSpacing: 0.8,
            ),
          ),
        ),
      ],
    );
  }
}

class _DistrictRankList extends StatelessWidget {
  const _DistrictRankList();

  static const _ranks = [
    _DistrictRankData(
      rank: 1,
      nameKey: LocaleKeys.onboardingMarketRankOneName,
      metaKey: LocaleKeys.onboardingMarketRankOneMeta,
      deltaKey: LocaleKeys.onboardingMarketRankOneDelta,
    ),
    _DistrictRankData(
      rank: 2,
      nameKey: LocaleKeys.onboardingMarketRankTwoName,
      metaKey: LocaleKeys.onboardingMarketRankTwoMeta,
      deltaKey: LocaleKeys.onboardingMarketRankTwoDelta,
    ),
    _DistrictRankData(
      rank: 3,
      nameKey: LocaleKeys.onboardingMarketRankThreeName,
      metaKey: LocaleKeys.onboardingMarketRankThreeMeta,
      deltaKey: LocaleKeys.onboardingMarketRankThreeDelta,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var index = 0; index < _ranks.length; index++) ...[
          if (index > 0) const SizedBox(height: 8),
          _DistrictRankRow(data: _ranks[index]),
        ],
      ],
    );
  }
}

class _DistrictRankData {
  const _DistrictRankData({
    required this.rank,
    required this.nameKey,
    required this.metaKey,
    required this.deltaKey,
  });

  final int rank;
  final String nameKey;
  final String metaKey;
  final String deltaKey;
}

class _DistrictRankRow extends StatelessWidget {
  const _DistrictRankRow({required this.data});

  final _DistrictRankData data;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerHigh,
      borderRadius: 12,
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          _RankBadge(rank: data.rank),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.nameKey.tr(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelLarge?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
                Text(
                  data.metaKey.tr(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          _DeltaChip(labelKey: data.deltaKey),
        ],
      ),
    );
  }
}

class _RankBadge extends StatelessWidget {
  const _RankBadge({required this.rank});

  final int rank;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: 0.082,
      height: 0.038,
      color: colorScheme.surfaceContainer,
      borderRadius: 8,
      alignment: Alignment.center,
      child: rank == 1
          ? Icon(
              Icons.workspace_premium,
              size: 18,
              color: colorScheme.secondary,
            )
          : Text(
              '$rank',
              style: textTheme.labelMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w700,
              ),
            ),
    );
  }
}

class _DeltaChip extends StatelessWidget {
  const _DeltaChip({required this.labelKey});

  final String labelKey;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLowest,
      borderRadius: 999,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.trending_up,
            size: 16,
            color: colorScheme.primaryContainer,
          ),
          const SizedBox(width: 4),
          Text(
            labelKey.tr(),
            style: textTheme.labelMedium?.copyWith(
              color: colorScheme.primaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
