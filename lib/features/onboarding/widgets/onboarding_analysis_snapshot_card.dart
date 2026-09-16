import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/constants/app_constants.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class OnboardingAnalysisSnapshotCard extends StatelessWidget {
  const OnboardingAnalysisSnapshotCard({super.key});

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
          Positioned(top: -64, right: -64, child: _AmbientGlow()),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _SnapshotHeader(),
              SizedBox(height: 12),
              _SnapshotMetrics(),
              SizedBox(height: 12),
              _SnapshotFooter(),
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
        width: 0.36,
        height: 0.17,
        color: glow.withValues(alpha: 0.12),
        shape: BoxShape.circle,
        customBoxShadow: [
          BoxShadow(color: glow.withValues(alpha: 0.22), blurRadius: 48),
        ],
      ),
    );
  }
}

class _SnapshotHeader extends StatelessWidget {
  const _SnapshotHeader();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        const CustomContainer(
          width: 0.143,
          height: 0.066,
          borderRadius: 8,
          clipBehavior: Clip.hardEdge,
          image: DecorationImage(
            image: AssetImage(AppConstants.onboardingWelcomeListingAsset),
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Expanded(child: _AnalysisLabel()),
                  SizedBox(width: 8),
                  _ReadyBadge(),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                LocaleKeys.onboardingWelcomeListingTitle.tr(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.headlineSmall?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _AnalysisLabel extends StatelessWidget {
  const _AnalysisLabel();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Text(
      LocaleKeys.onboardingWelcomeAnalysisLabel.tr(),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: textTheme.labelSmall?.copyWith(
        color: colorScheme.onSurfaceVariant,
        letterSpacing: 0.8,
      ),
    );
  }
}

class _ReadyBadge extends StatelessWidget {
  const _ReadyBadge();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.primaryContainer,
      borderRadius: 999,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      customBoxShadow: [
        BoxShadow(
          color: colorScheme.primaryContainer.withValues(alpha: 0.3),
          blurRadius: 12,
        ),
      ],
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.check, size: 12, color: colorScheme.onPrimaryContainer),
          const SizedBox(width: 4),
          Text(
            LocaleKeys.onboardingWelcomeReady.tr(),
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.onPrimaryContainer,
              fontWeight: FontWeight.w700,
              letterSpacing: 0,
            ),
          ),
        ],
      ),
    );
  }
}

class _SnapshotMetrics extends StatelessWidget {
  const _SnapshotMetrics();

  static const _metrics = [
    _RiskMetricData(
      icon: Icons.gavel,
      labelKey: LocaleKeys.onboardingWelcomeLegalRisk,
      valueKey: LocaleKeys.onboardingWelcomeLegalRiskValue,
      progress: 0.22,
      isSecondary: false,
    ),
    _RiskMetricData(
      icon: Icons.warning_amber_rounded,
      labelKey: LocaleKeys.onboardingWelcomeQuakeRisk,
      valueKey: LocaleKeys.onboardingWelcomeQuakeRiskValue,
      progress: 0.45,
      isSecondary: true,
    ),
    _RiskMetricData(
      icon: Icons.trending_down,
      labelKey: LocaleKeys.onboardingWelcomePriceRisk,
      valueKey: LocaleKeys.onboardingWelcomePriceRiskValue,
      progress: 0.18,
      isSecondary: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainer.withValues(alpha: 0.6),
      borderRadius: 8,
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          _RiskMetricRow(metric: _metrics[0]),
          const SizedBox(height: 8),
          _RiskMetricRow(metric: _metrics[1]),
          const SizedBox(height: 8),
          _RiskMetricRow(metric: _metrics[2]),
        ],
      ),
    );
  }
}

class _RiskMetricData {
  const _RiskMetricData({
    required this.icon,
    required this.labelKey,
    required this.valueKey,
    required this.progress,
    required this.isSecondary,
  });

  final IconData icon;
  final String labelKey;
  final String valueKey;
  final double progress;
  final bool isSecondary;
}

class _RiskMetricRow extends StatelessWidget {
  const _RiskMetricRow({required this.metric});

  final _RiskMetricData metric;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final accent = metric.isSecondary
        ? colorScheme.secondary
        : colorScheme.primaryContainer;

    return Column(
      children: [
        Row(
          children: [
            Icon(metric.icon, size: 14, color: accent),
            const SizedBox(width: 6),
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
              style: textTheme.labelSmall?.copyWith(
                color: accent,
                fontWeight: FontWeight.w700,
                letterSpacing: 0,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        _RiskProgressBar(progress: metric.progress, color: accent),
      ],
    );
  }
}

class _RiskProgressBar extends StatelessWidget {
  const _RiskProgressBar({required this.progress, required this.color});

  final double progress;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CustomContainer(
      width: null,
      height: 0.007,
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
          customBoxShadow: [
            BoxShadow(color: color.withValues(alpha: 0.5), blurRadius: 8),
          ],
        ),
      ),
    );
  }
}

class _SnapshotFooter extends StatelessWidget {
  const _SnapshotFooter();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        CustomContainer(
          width: null,
          height: null,
          color: colorScheme.primaryContainer.withValues(alpha: 0.15),
          borderRadius: 999,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.arrow_downward,
                size: 16,
                color: colorScheme.primaryContainer,
              ),
              const SizedBox(width: 6),
              Text(
                LocaleKeys.onboardingWelcomeAffordable.tr(),
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.primaryContainer,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const Spacer(),
        CustomContainer(
          width: 0.015,
          height: 0.007,
          color: colorScheme.primaryContainer,
          shape: BoxShape.circle,
        ),
        const SizedBox(width: 6),
        Text(
          LocaleKeys.onboardingWelcomeAiVerified.tr(),
          style: textTheme.labelSmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
            letterSpacing: 0,
          ),
        ),
      ],
    );
  }
}
