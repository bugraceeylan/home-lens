import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class OnboardingSafetySnapshotCard extends StatelessWidget {
  const OnboardingSafetySnapshotCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLow,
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
            children: [
              _SafetyHeader(),
              SizedBox(height: 12),
              _SafetyLocationRow(),
              SizedBox(height: 16),
              _SafetyMetrics(),
            ],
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

class _SafetyHeader extends StatelessWidget {
  const _SafetyHeader();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Icon(Icons.shield, size: 20, color: colorScheme.primaryContainer),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            LocaleKeys.onboardingReportContentsTitle.tr(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.headlineSmall?.copyWith(
              color: colorScheme.onSurface,
            ),
          ),
        ),
        const SizedBox(width: 8),
        const _ActiveBadge(),
      ],
    );
  }
}

class _ActiveBadge extends StatelessWidget {
  const _ActiveBadge();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.primaryContainer.withValues(alpha: 0.15),
      borderRadius: 999,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomContainer(
            width: 0.015,
            height: 0.007,
            color: colorScheme.primaryContainer,
            shape: BoxShape.circle,
          ),
          const SizedBox(width: 4),
          Text(
            LocaleKeys.onboardingReportContentsActive.tr(),
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.primaryContainer,
              letterSpacing: 0,
            ),
          ),
        ],
      ),
    );
  }
}

class _SafetyLocationRow extends StatelessWidget {
  const _SafetyLocationRow();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Icon(Icons.location_on, size: 18, color: colorScheme.onSurfaceVariant),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            LocaleKeys.onboardingWelcomeListingTitle.tr(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(width: 8),
        CustomContainer(
          width: null,
          height: null,
          color: colorScheme.surfaceContainerHigh,
          borderRadius: 6,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          child: Text(
            LocaleKeys.onboardingReportContentsGrade.tr(),
            style: textTheme.labelMedium?.copyWith(
              color: colorScheme.primaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}

class _SafetyMetrics extends StatelessWidget {
  const _SafetyMetrics();

  static const _metrics = [
    _SafetyMetricData(
      labelKey: LocaleKeys.onboardingReportContentsSoil,
      valueKey: LocaleKeys.onboardingReportContentsSoilValue,
      progress: 0.85,
      isSecondary: false,
    ),
    _SafetyMetricData(
      labelKey: LocaleKeys.onboardingReportContentsCode,
      valueKey: LocaleKeys.onboardingReportContentsCodeValue,
      progress: 0.9,
      isSecondary: false,
    ),
    _SafetyMetricData(
      labelKey: LocaleKeys.onboardingReportContentsPriceBalance,
      valueKey: LocaleKeys.onboardingReportContentsPriceBalanceValue,
      progress: 0.45,
      isSecondary: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _SafetyMetricRow(metric: _metrics[0]),
        const SizedBox(height: 8),
        _SafetyMetricRow(metric: _metrics[1]),
        const SizedBox(height: 8),
        _SafetyMetricRow(metric: _metrics[2]),
      ],
    );
  }
}

class _SafetyMetricData {
  const _SafetyMetricData({
    required this.labelKey,
    required this.valueKey,
    required this.progress,
    required this.isSecondary,
  });

  final String labelKey;
  final String valueKey;
  final double progress;
  final bool isSecondary;
}

class _SafetyMetricRow extends StatelessWidget {
  const _SafetyMetricRow({required this.metric});

  final _SafetyMetricData metric;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final valueColor = metric.isSecondary
        ? colorScheme.secondary
        : colorScheme.primaryContainer;
    final barColor = metric.isSecondary
        ? colorScheme.secondaryContainer
        : colorScheme.primaryContainer;

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                metric.labelKey.tr(),
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            Text(
              metric.valueKey.tr(),
              style: textTheme.labelMedium?.copyWith(
                color: valueColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        _SafetyProgressBar(
          progress: metric.progress,
          color: barColor,
          glow: !metric.isSecondary,
        ),
      ],
    );
  }
}

class _SafetyProgressBar extends StatelessWidget {
  const _SafetyProgressBar({
    required this.progress,
    required this.color,
    required this.glow,
  });

  final double progress;
  final Color color;
  final bool glow;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CustomContainer(
      width: null,
      height: 0.009,
      color: colorScheme.surfaceContainerHighest,
      borderRadius: 999,
      clipBehavior: Clip.hardEdge,
      alignment: Alignment.centerLeft,
      child: FractionallySizedBox(
        widthFactor: progress,
        heightFactor: 1,
        child: CustomContainer(
          width: null,
          height: null,
          color: color,
          borderRadius: 999,
          customBoxShadow: glow
              ? [BoxShadow(color: color.withValues(alpha: 0.4), blurRadius: 8)]
              : null,
        ),
      ),
    );
  }
}
