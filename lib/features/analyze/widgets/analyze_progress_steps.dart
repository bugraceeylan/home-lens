import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';
import 'package:home_lens/features/analyze/viewmodels/analyze_progress_step.dart';

class AnalyzeProgressSteps extends StatelessWidget {
  const AnalyzeProgressSteps({
    required this.stageIndex,
    required this.stageTotal,
    required this.steps,
    super.key,
  });

  final int stageIndex;
  final int stageTotal;
  final List<AnalyzeProgressStep> steps;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _StagesHeader(stageIndex: stageIndex, stageTotal: stageTotal),
        const SizedBox(height: 8),
        for (var i = 0; i < steps.length; i++) ...[
          _StepTile(step: steps[i]),
          if (i != steps.length - 1) const SizedBox(height: 8),
        ],
      ],
    );
  }
}

class _StagesHeader extends StatelessWidget {
  const _StagesHeader({required this.stageIndex, required this.stageTotal});

  final int stageIndex;
  final int stageTotal;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Expanded(
          child: Text(
            LocaleKeys.analyzeProgressStages.tr().toUpperCase(),
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
            ),
          ),
        ),
        Text(
          LocaleKeys.analyzeProgressStagesCount
              .tr(namedArgs: {'current': '$stageIndex', 'total': '$stageTotal'})
              .toUpperCase(),
          style: textTheme.labelMedium?.copyWith(
            color: colorScheme.primaryContainer,
            fontFamily: 'Courier',
          ),
        ),
      ],
    );
  }
}

class _StepTile extends StatelessWidget {
  const _StepTile({required this.step});

  final AnalyzeProgressStep step;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isProcessing = step.phase == AnalyzeStepPhase.processing;
    final isPending = step.phase == AnalyzeStepPhase.pending;

    return Opacity(
      opacity: isPending ? 0.6 : 1,
      child: CustomContainer(
        width: null,
        height: null,
        color: isProcessing
            ? colorScheme.surfaceContainerHigh
            : colorScheme.surfaceContainerLow.withValues(
                alpha: isPending ? 0.6 : 1,
              ),
        borderRadius: 12,
        padding: const EdgeInsets.all(8),
        child: Row(
          children: [
            if (isProcessing) ...[
              CustomContainer(
                width: 0.008,
                height: 0.038,
                color: colorScheme.primaryContainer,
                borderRadius: 999,
              ),
              const SizedBox(width: 8),
            ],
            _StepIcon(phase: step.phase),
            const SizedBox(width: 8),
            Expanded(child: _StepCopy(step: step)),
            const SizedBox(width: 8),
            _StepBadge(step: step),
          ],
        ),
      ),
    );
  }
}

class _StepIcon extends StatelessWidget {
  const _StepIcon({required this.phase});

  final AnalyzeStepPhase phase;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isPending = phase == AnalyzeStepPhase.pending;
    final icon = switch (phase) {
      AnalyzeStepPhase.completed => Icons.check_circle,
      AnalyzeStepPhase.processing => Icons.sync,
      AnalyzeStepPhase.pending => Icons.schedule,
    };

    return CustomContainer(
      width: 0.082,
      height: 0.038,
      color: isPending
          ? colorScheme.surfaceContainerHighest
          : colorScheme.primaryContainer.withValues(alpha: 0.15),
      borderRadius: 8,
      alignment: Alignment.center,
      child: Icon(
        icon,
        size: 18,
        color: isPending
            ? colorScheme.onSurfaceVariant
            : colorScheme.primaryContainer,
      ),
    );
  }
}

class _StepCopy extends StatelessWidget {
  const _StepCopy({required this.step});

  final AnalyzeProgressStep step;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isProcessing = step.phase == AnalyzeStepPhase.processing;
    final isPending = step.phase == AnalyzeStepPhase.pending;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          step.titleKey.tr(),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: textTheme.titleMedium?.copyWith(
            color: isPending
                ? colorScheme.onSurfaceVariant
                : isProcessing
                ? colorScheme.primary
                : colorScheme.onSurface,
            fontSize: 14,
            fontWeight: isProcessing ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
        Text(
          step.subtitleKey.tr(),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: textTheme.labelSmall?.copyWith(
            color: isProcessing
                ? colorScheme.primaryContainer
                : colorScheme.onSurfaceVariant,
            fontSize: 10,
          ),
        ),
      ],
    );
  }
}

class _StepBadge extends StatelessWidget {
  const _StepBadge({required this.step});

  final AnalyzeProgressStep step;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isProcessing = step.phase == AnalyzeStepPhase.processing;
    final isPending = step.phase == AnalyzeStepPhase.pending;

    return CustomContainer(
      width: null,
      height: null,
      color: isProcessing
          ? colorScheme.primaryContainer
          : isPending
          ? colorScheme.surfaceContainerHighest
          : colorScheme.primaryContainer.withValues(alpha: 0.1),
      borderRadius: 999,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      child: Text(
        step.badgeKey.tr().toUpperCase(),
        style: textTheme.labelSmall?.copyWith(
          color: isProcessing
              ? colorScheme.onPrimary
              : isPending
              ? colorScheme.onSurfaceVariant
              : colorScheme.primaryContainer,
          fontSize: 11,
          fontWeight: isProcessing ? FontWeight.w700 : FontWeight.w500,
          fontFamily: 'Courier',
        ),
      ),
    );
  }
}
