import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';
import 'package:home_lens/features/analyze/widgets/analyze_report_section.dart';

enum _AfadCodePhase { obsolete, revised, active }

class _AfadCodeStep {
  const _AfadCodeStep({
    required this.titleKey,
    required this.statusKey,
    required this.bodyKey,
    required this.phase,
  });

  final String titleKey;
  final String statusKey;
  final String bodyKey;
  final _AfadCodePhase phase;
}

const List<_AfadCodeStep> _codeSteps = [
  _AfadCodeStep(
    titleKey: LocaleKeys.analyzeAfadCode1998Title,
    statusKey: LocaleKeys.analyzeAfadCode1998Status,
    bodyKey: LocaleKeys.analyzeAfadCode1998Body,
    phase: _AfadCodePhase.obsolete,
  ),
  _AfadCodeStep(
    titleKey: LocaleKeys.analyzeAfadCode2007Title,
    statusKey: LocaleKeys.analyzeAfadCode2007Status,
    bodyKey: LocaleKeys.analyzeAfadCode2007Body,
    phase: _AfadCodePhase.revised,
  ),
  _AfadCodeStep(
    titleKey: LocaleKeys.analyzeAfadCode2018Title,
    statusKey: LocaleKeys.analyzeAfadCode2018Status,
    bodyKey: LocaleKeys.analyzeAfadCode2018Body,
    phase: _AfadCodePhase.active,
  ),
];

class AnalyzeAfadCode extends StatelessWidget {
  const AnalyzeAfadCode({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AnalyzeReportSection(
      icon: Icons.apartment,
      titleKey: LocaleKeys.analyzeAfadCodeTitle,
      trailing: Text(
        LocaleKeys.analyzeAfadCodeYear.tr(),
        style: textTheme.labelSmall?.copyWith(
          color: colorScheme.outline,
          fontFamily: 'Courier',
        ),
      ),
      child: CustomContainer(
        width: null,
        height: null,
        color: Colors.transparent,
        padding: const EdgeInsets.only(left: 6),
        border: Border(
          left: BorderSide(
            color: colorScheme.surfaceContainerHighest,
            width: 2,
          ),
        ),
        child: Column(
          children: [
            for (var i = 0; i < _codeSteps.length; i++) ...[
              if (i > 0) const SizedBox(height: 12),
              _CodeStep(step: _codeSteps[i]),
            ],
          ],
        ),
      ),
    );
  }
}

class _CodeStep extends StatelessWidget {
  const _CodeStep({required this.step});

  final _AfadCodeStep step;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isActive = step.phase == _AfadCodePhase.active;
    final dotColor = switch (step.phase) {
      _AfadCodePhase.obsolete => colorScheme.error,
      _AfadCodePhase.revised => colorScheme.surfaceContainerHighest,
      _AfadCodePhase.active => colorScheme.primaryContainer,
    };
    final statusColor = switch (step.phase) {
      _AfadCodePhase.obsolete => colorScheme.error,
      _AfadCodePhase.revised => colorScheme.outline,
      _AfadCodePhase.active => colorScheme.onPrimaryContainer,
    };

    return CustomContainer(
      width: null,
      height: null,
      color: isActive ? colorScheme.surfaceContainerHigh : Colors.transparent,
      borderRadius: isActive ? 8 : 0,
      padding: isActive ? const EdgeInsets.all(12) : EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomContainer(
                width: 0.02,
                height: 0.009,
                color: colorScheme.surfaceContainerLowest,
                shape: BoxShape.circle,
                alignment: Alignment.center,
                child: CustomContainer(
                  width: 0.012,
                  height: 0.006,
                  color: dotColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  step.titleKey.tr(),
                  style: textTheme.bodyMedium?.copyWith(
                    color: isActive
                        ? colorScheme.onSurface
                        : colorScheme.outline,
                    fontWeight: isActive ? FontWeight.w700 : FontWeight.w600,
                  ),
                ),
              ),
              if (isActive)
                CustomContainer(
                  width: null,
                  height: null,
                  color: colorScheme.primaryContainer,
                  borderRadius: 6,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  child: Text(
                    step.statusKey.tr().toUpperCase(),
                    style: textTheme.labelSmall?.copyWith(
                      color: statusColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                )
              else
                Text(
                  step.statusKey.tr(),
                  style: textTheme.labelSmall?.copyWith(color: statusColor),
                ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            step.bodyKey.tr(),
            style: textTheme.bodySmall?.copyWith(
              color: isActive
                  ? colorScheme.onSurfaceVariant
                  : colorScheme.outline,
            ),
          ),
        ],
      ),
    );
  }
}
