import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';
import 'package:home_lens/features/analyze/widgets/analyze_report_section.dart';

class AnalyzeReportRisk extends StatelessWidget {
  const AnalyzeReportRisk({
    required this.legalRisk,
    required this.afadRisk,
    required this.priceRisk,
    super.key,
  });

  final double legalRisk;
  final double afadRisk;
  final double priceRisk;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AnalyzeReportSection(
      icon: Icons.smart_toy_outlined,
      titleKey: LocaleKeys.analyzeReportRiskTitle,
      trailing: Text(
        LocaleKeys.analyzeReportRiskVersion.tr(),
        style: textTheme.labelSmall?.copyWith(
          color: colorScheme.onSurfaceVariant,
          fontFamily: 'Courier',
        ),
      ),
      child: Column(
        children: [
          _RiskRow(
            labelKey: LocaleKeys.analyzeReportRiskLegal,
            valueKey: LocaleKeys.analyzeReportRiskLegalValue,
            captionKey: LocaleKeys.analyzeReportRiskLegalCaption,
            progress: legalRisk,
            color: colorScheme.primaryContainer,
          ),
          const SizedBox(height: 12),
          _RiskRow(
            labelKey: LocaleKeys.analyzeReportRiskAfad,
            valueKey: LocaleKeys.analyzeReportRiskAfadValue,
            captionKey: LocaleKeys.analyzeReportRiskAfadCaption,
            progress: afadRisk,
            color: colorScheme.primaryContainer,
          ),
          const SizedBox(height: 12),
          _RiskRow(
            labelKey: LocaleKeys.analyzeReportRiskPrice,
            valueKey: LocaleKeys.analyzeReportRiskPriceValue,
            captionKey: LocaleKeys.analyzeReportRiskPriceCaption,
            progress: priceRisk,
            color: colorScheme.secondary,
          ),
        ],
      ),
    );
  }
}

class _RiskRow extends StatelessWidget {
  const _RiskRow({
    required this.labelKey,
    required this.valueKey,
    required this.captionKey,
    required this.progress,
    required this.color,
  });

  final String labelKey;
  final String valueKey;
  final String captionKey;
  final double progress;
  final Color color;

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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  labelKey.tr(),
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
              Text(
                valueKey.tr(),
                style: textTheme.labelMedium?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Courier',
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          CustomContainer(
            width: null,
            height: 0.007,
            color: colorScheme.surfaceContainerHighest,
            borderRadius: 999,
            alignment: Alignment.centerLeft,
            clipBehavior: Clip.antiAlias,
            child: FractionallySizedBox(
              widthFactor: progress.clamp(0, 1),
              heightFactor: 1,
              child: CustomContainer(
                width: null,
                height: null,
                color: color,
                borderRadius: 999,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            captionKey.tr(),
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
