import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';
import 'package:home_lens/features/analyze/widgets/analyze_report_section.dart';

class AnalyzeReportVisual extends StatelessWidget {
  const AnalyzeReportVisual({required this.conditionScore, super.key});

  final int conditionScore;

  @override
  Widget build(BuildContext context) {
    return AnalyzeReportSection(
      icon: Icons.photo_camera_outlined,
      titleKey: LocaleKeys.analyzeReportVisualTitle,
      trailing: const _ScanBadge(),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: _ConditionCard(score: conditionScore)),
              const SizedBox(width: 8),
              const Expanded(child: _RenovationCard()),
            ],
          ),
          const SizedBox(height: 8),
          const _DetectionRow(
            icon: Icons.countertops_outlined,
            titleKey: LocaleKeys.analyzeReportKitchenTitle,
            bodyKey: LocaleKeys.analyzeReportKitchenBody,
          ),
          const SizedBox(height: 8),
          const _DetectionRow(
            icon: Icons.layers_outlined,
            titleKey: LocaleKeys.analyzeReportFloorTitle,
            bodyKey: LocaleKeys.analyzeReportFloorBody,
          ),
          const SizedBox(height: 8),
          const _DetectionRow(
            icon: Icons.wb_sunny_outlined,
            titleKey: LocaleKeys.analyzeReportLightTitle,
            bodyKey: LocaleKeys.analyzeReportLightBody,
          ),
          const SizedBox(height: 8),
          const _DetectionRow(
            icon: Icons.gpp_good_outlined,
            titleKey: LocaleKeys.analyzeReportDefectTitle,
            bodyKey: LocaleKeys.analyzeReportDefectBody,
          ),
        ],
      ),
    );
  }
}

class _ScanBadge extends StatelessWidget {
  const _ScanBadge();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.primaryContainer.withValues(alpha: 0.2),
      borderRadius: 999,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      child: Text(
        LocaleKeys.analyzeReportVisualBadge.tr(),
        style: textTheme.labelSmall?.copyWith(
          color: colorScheme.primaryContainer,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _ConditionCard extends StatelessWidget {
  const _ConditionCard({required this.score});

  final int score;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLow,
      borderRadius: 8,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.verified_user,
                size: 18,
                color: colorScheme.primaryContainer,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  LocaleKeys.analyzeReportConditionLabel.tr().toUpperCase(),
                  style: textTheme.labelSmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    fontSize: 10,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                '$score',
                style: textTheme.titleLarge?.copyWith(
                  color: colorScheme.primaryContainer,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Courier',
                ),
              ),
              const SizedBox(width: 4),
              Text(
                LocaleKeys.analyzeReportConditionMax.tr(),
                style: textTheme.labelSmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontFamily: 'Courier',
                ),
              ),
            ],
          ),
          Text(
            LocaleKeys.analyzeReportConditionCaption.tr(),
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}

class _RenovationCard extends StatelessWidget {
  const _RenovationCard();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLow,
      borderRadius: 8,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.handyman_outlined,
                size: 18,
                color: colorScheme.secondary,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  LocaleKeys.analyzeReportRenovationLabel.tr().toUpperCase(),
                  style: textTheme.labelSmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    fontSize: 10,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            LocaleKeys.analyzeReportRenovationValue.tr(),
            style: textTheme.titleMedium?.copyWith(
              color: colorScheme.secondary,
              fontWeight: FontWeight.w700,
              fontFamily: 'Courier',
            ),
          ),
          Text(
            LocaleKeys.analyzeReportRenovationCaption.tr(),
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}

class _DetectionRow extends StatelessWidget {
  const _DetectionRow({
    required this.icon,
    required this.titleKey,
    required this.bodyKey,
  });

  final IconData icon;
  final String titleKey;
  final String bodyKey;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLow,
      borderRadius: 8,
      padding: const EdgeInsets.all(10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: colorScheme.primaryContainer),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titleKey.tr(),
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  bodyKey.tr(),
                  style: textTheme.labelSmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
