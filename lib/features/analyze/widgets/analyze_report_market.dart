import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';
import 'package:home_lens/features/analyze/widgets/analyze_report_section.dart';

class AnalyzeReportMarket extends StatelessWidget {
  const AnalyzeReportMarket({required this.listingMarker, super.key});

  final double listingMarker;

  @override
  Widget build(BuildContext context) {
    return AnalyzeReportSection(
      icon: Icons.query_stats,
      iconColor: Theme.of(context).colorScheme.secondary,
      titleKey: LocaleKeys.analyzeReportMarketTitle,
      trailing: const _MarketBadge(),
      child: Column(
        children: [
          _MarketGauge(listingMarker: listingMarker),
          const SizedBox(height: 8),
          const _MarketNote(),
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
      color: colorScheme.primaryContainer.withValues(alpha: 0.2),
      borderRadius: 999,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      child: Text(
        LocaleKeys.analyzeReportMarketBadge.tr(),
        style: textTheme.labelSmall?.copyWith(
          color: colorScheme.primaryContainer,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _MarketGauge extends StatelessWidget {
  const _MarketGauge({required this.listingMarker});

  final double listingMarker;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        CustomContainer(
          width: null,
          height: 0.014,
          borderRadius: 999,
          gradient: LinearGradient(
            colors: [
              colorScheme.primaryContainer,
              colorScheme.secondary,
              colorScheme.error,
            ],
          ),
        ),
        const SizedBox(height: 6),
        LayoutBuilder(
          builder: (context, constraints) {
            return SizedBox(
              height: 36,
              width: constraints.maxWidth,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    left: constraints.maxWidth * listingMarker - 40,
                    child: const _ListingMarker(),
                  ),
                ],
              ),
            );
          },
        ),
        const _MarketScale(),
      ],
    );
  }
}

class _ListingMarker extends StatelessWidget {
  const _ListingMarker();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Transform.rotate(
          angle: 0.785,
          child: CustomContainer(
            width: 0.025,
            height: 0.012,
            color: colorScheme.secondary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          LocaleKeys.analyzeReportMarketListing.tr(),
          style: textTheme.labelSmall?.copyWith(
            color: colorScheme.secondary,
            fontWeight: FontWeight.w700,
            fontFamily: 'Courier',
          ),
        ),
      ],
    );
  }
}

class _MarketScale extends StatelessWidget {
  const _MarketScale();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Expanded(
          child: _ScaleCell(
            valueKey: LocaleKeys.analyzeReportMarketMin,
            zoneKey: LocaleKeys.analyzeReportMarketMinZone,
            valueColor: colorScheme.primaryContainer,
            textTheme: textTheme,
            align: CrossAxisAlignment.start,
          ),
        ),
        Expanded(
          child: _ScaleCell(
            valueKey: LocaleKeys.analyzeReportMarketAvg,
            zoneKey: LocaleKeys.analyzeReportMarketAvgZone,
            valueColor: colorScheme.onSurface,
            textTheme: textTheme,
            align: CrossAxisAlignment.center,
          ),
        ),
        Expanded(
          child: _ScaleCell(
            valueKey: LocaleKeys.analyzeReportMarketMax,
            zoneKey: LocaleKeys.analyzeReportMarketMaxZone,
            valueColor: colorScheme.error,
            textTheme: textTheme,
            align: CrossAxisAlignment.end,
          ),
        ),
      ],
    );
  }
}

class _ScaleCell extends StatelessWidget {
  const _ScaleCell({
    required this.valueKey,
    required this.zoneKey,
    required this.valueColor,
    required this.textTheme,
    required this.align,
  });

  final String valueKey;
  final String zoneKey;
  final Color valueColor;
  final TextTheme textTheme;
  final CrossAxisAlignment align;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: align,
      children: [
        Text(
          valueKey.tr(),
          style: textTheme.labelSmall?.copyWith(
            color: valueColor,
            fontWeight: FontWeight.w600,
            fontFamily: 'Courier',
            fontSize: 10,
          ),
        ),
        Text(
          zoneKey.tr(),
          style: textTheme.labelSmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
            fontSize: 10,
          ),
        ),
      ],
    );
  }
}

class _MarketNote extends StatelessWidget {
  const _MarketNote();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLowest,
      borderRadius: 8,
      padding: const EdgeInsets.all(10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.verified, size: 18, color: colorScheme.primaryContainer),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              LocaleKeys.analyzeReportMarketNote.tr(),
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
