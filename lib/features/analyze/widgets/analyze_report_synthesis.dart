import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';
import 'package:home_lens/features/analyze/widgets/analyze_report_section.dart';

class AnalyzeReportSynthesis extends StatelessWidget {
  const AnalyzeReportSynthesis({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AnalyzeReportSection(
      icon: Icons.auto_awesome,
      titleKey: LocaleKeys.analyzeReportSynthesisTitle,
      trailing: const _DoneBadge(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocaleKeys.analyzeReportSynthesisBody.tr(),
            style: textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 12),
          const Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _StatusChip(
                labelKey: LocaleKeys.analyzeReportChipDeed,
                warn: false,
              ),
              _StatusChip(
                labelKey: LocaleKeys.analyzeReportChipSoil,
                warn: false,
              ),
              _StatusChip(
                labelKey: LocaleKeys.analyzeReportChipFee,
                warn: true,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DoneBadge extends StatelessWidget {
  const _DoneBadge();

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
        LocaleKeys.analyzeReportSynthesisBadge.tr(),
        style: textTheme.labelSmall?.copyWith(
          color: colorScheme.primaryContainer,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.labelKey, required this.warn});

  final String labelKey;
  final bool warn;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final color = warn ? colorScheme.secondary : colorScheme.primaryContainer;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLow,
      borderRadius: 999,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomContainer(
            width: 0.015,
            height: 0.007,
            color: color,
            shape: BoxShape.circle,
          ),
          const SizedBox(width: 6),
          Text(
            labelKey.tr(),
            style: textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
