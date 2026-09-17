import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';
import 'package:home_lens/features/analyze/widgets/analyze_report_section.dart';

class AnalyzeReportProperty extends StatelessWidget {
  const AnalyzeReportProperty({super.key});

  static const List<(IconData, String, String, String)> _facts = [
    (
      Icons.bed_outlined,
      LocaleKeys.analyzeReportFactRoomsLabel,
      LocaleKeys.analyzeReportFactRoomsValue,
      LocaleKeys.analyzeReportFactRoomsCaption,
    ),
    (
      Icons.straighten,
      LocaleKeys.analyzeReportFactAreaLabel,
      LocaleKeys.analyzeReportFactAreaValue,
      LocaleKeys.analyzeReportFactAreaCaption,
    ),
    (
      Icons.hvac,
      LocaleKeys.analyzeReportFactHeatLabel,
      LocaleKeys.analyzeReportFactHeatValue,
      LocaleKeys.analyzeReportFactHeatCaption,
    ),
    (
      Icons.domain_verification_outlined,
      LocaleKeys.analyzeReportFactAgeLabel,
      LocaleKeys.analyzeReportFactAgeValue,
      LocaleKeys.analyzeReportFactAgeCaption,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AnalyzeReportSection(
      icon: Icons.apartment,
      titleKey: LocaleKeys.analyzeReportFactsTitle,
      trailing: CustomContainer(
        width: null,
        height: null,
        color: colorScheme.surfaceContainerHighest,
        borderRadius: 999,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        child: Text(
          LocaleKeys.analyzeReportFactsBadge.tr(),
          style: textTheme.labelSmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
            fontFamily: 'Courier',
          ),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: _FactTile(fact: _facts[0])),
              const SizedBox(width: 8),
              Expanded(child: _FactTile(fact: _facts[1])),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(child: _FactTile(fact: _facts[2])),
              const SizedBox(width: 8),
              Expanded(child: _FactTile(fact: _facts[3])),
            ],
          ),
        ],
      ),
    );
  }
}

class _FactTile extends StatelessWidget {
  const _FactTile({required this.fact});

  final (IconData, String, String, String) fact;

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
              Icon(fact.$1, size: 18, color: colorScheme.onSurfaceVariant),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  fact.$2.tr().toUpperCase(),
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
            fact.$3.tr(),
            style: textTheme.titleMedium?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            fact.$4.tr(),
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
