import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class AnalyzeProgressTip extends StatelessWidget {
  const AnalyzeProgressTip({
    required this.progressPercent,
    required this.etaKey,
    super.key,
  });

  final int progressPercent;
  final String etaKey;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerHigh.withValues(alpha: 0.6),
      borderRadius: 16,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const _TipCopy(),
          const SizedBox(height: 12),
          _EtaRow(etaKey: etaKey),
          const SizedBox(height: 8),
          _EtaBar(progressPercent: progressPercent),
        ],
      ),
    );
  }
}

class _TipCopy extends StatelessWidget {
  const _TipCopy();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomContainer(
          width: 0.072,
          height: 0.033,
          color: colorScheme.surfaceContainerHighest,
          borderRadius: 8,
          alignment: Alignment.center,
          child: Icon(
            Icons.tips_and_updates_outlined,
            size: 16,
            color: colorScheme.primaryContainer,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                LocaleKeys.analyzeProgressTipTitle.tr(),
                style: textTheme.titleMedium?.copyWith(
                  color: colorScheme.primary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                LocaleKeys.analyzeProgressTipBody.tr(),
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _EtaRow extends StatelessWidget {
  const _EtaRow({required this.etaKey});

  final String etaKey;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Icon(
          Icons.hourglass_top,
          size: 13,
          color: colorScheme.primaryContainer,
        ),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            LocaleKeys.analyzeProgressEtaLabel.tr(),
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
              fontSize: 11,
              fontFamily: 'Courier',
            ),
          ),
        ),
        Text(
          etaKey.tr(),
          style: textTheme.labelSmall?.copyWith(
            color: colorScheme.primary,
            fontWeight: FontWeight.w600,
            fontFamily: 'Courier',
          ),
        ),
      ],
    );
  }
}

class _EtaBar extends StatelessWidget {
  const _EtaBar({required this.progressPercent});

  final int progressPercent;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final factor = (progressPercent / 100).clamp(0.0, 1.0);

    return CustomContainer(
      width: null,
      height: 0.007,
      color: colorScheme.surfaceContainerLowest,
      borderRadius: 999,
      alignment: Alignment.centerLeft,
      clipBehavior: Clip.antiAlias,
      child: FractionallySizedBox(
        widthFactor: factor,
        heightFactor: 1,
        child: CustomContainer(
          width: null,
          height: null,
          color: colorScheme.primaryContainer,
          borderRadius: 999,
          customBoxShadow: [
            BoxShadow(
              color: colorScheme.primaryContainer.withValues(alpha: 0.7),
              blurRadius: 8,
            ),
          ],
        ),
      ),
    );
  }
}
