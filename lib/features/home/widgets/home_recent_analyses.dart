import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';
import 'package:home_lens/features/home/viewmodels/home_recent_analysis.dart';

class HomeRecentAnalyses extends StatelessWidget {
  const HomeRecentAnalyses({
    required this.items,
    required this.onSeeAll,
    super.key,
  });

  final List<HomeRecentAnalysis> items;
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _RecentHeader(count: items.length, onSeeAll: onSeeAll),
        const SizedBox(height: 8),
        for (var index = 0; index < items.length; index++) ...[
          if (index > 0) const SizedBox(height: 8),
          _RecentAnalysisCard(item: items[index]),
        ],
      ],
    );
  }
}

class _RecentHeader extends StatelessWidget {
  const _RecentHeader({required this.count, required this.onSeeAll});

  final int count;
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Expanded(
          child: Row(
            children: [
              Flexible(
                child: Text(
                  LocaleKeys.homeRecentAnalyses.tr(),
                  style: textTheme.titleLarge?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              CustomContainer(
                width: 0.051,
                height: 0.024,
                color: colorScheme.surfaceContainerHigh,
                shape: BoxShape.circle,
                alignment: Alignment.center,
                child: Text(
                  '$count',
                  style: textTheme.labelSmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
        CustomContainer(
          width: null,
          height: null,
          color: Colors.transparent,
          onTap: onSeeAll,
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                LocaleKeys.homeSeeAll.tr(),
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.primaryContainer,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Icon(
                Icons.chevron_right,
                size: 16,
                color: colorScheme.primaryContainer,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _RecentAnalysisCard extends StatelessWidget {
  const _RecentAnalysisCard({required this.item});

  final HomeRecentAnalysis item;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final statusColor = switch (item.tone) {
      HomeAnalysisTone.safe => colorScheme.primaryContainer,
      HomeAnalysisTone.warning => colorScheme.secondary,
    };
    final statusIcon = switch (item.statusKind) {
      HomeAnalysisStatusKind.verified => Icons.verified,
      HomeAnalysisStatusKind.warning => Icons.warning_amber_rounded,
      HomeAnalysisStatusKind.shield => Icons.shield,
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
            width: 0.123,
            height: 0.056,
            borderRadius: 8,
            clipBehavior: Clip.hardEdge,
            image: DecorationImage(
              image: AssetImage(item.imageAsset),
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.titleKey.tr(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleMedium?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  item.priceKey.tr(),
                  style: textTheme.labelMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              CustomContainer(
                width: null,
                height: null,
                color: statusColor.withValues(alpha: 0.15),
                borderRadius: 999,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(statusIcon, size: 14, color: statusColor),
                    const SizedBox(width: 4),
                    Text(
                      item.statusKey.tr(),
                      style: textTheme.labelSmall?.copyWith(
                        color: statusColor,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                item.timeKey.tr(),
                style: textTheme.labelSmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
