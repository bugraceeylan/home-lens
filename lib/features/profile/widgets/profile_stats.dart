import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class ProfileStats extends StatelessWidget {
  const ProfileStats({
    required this.analyzedCount,
    required this.savedCount,
    required this.pdfCount,
    super.key,
  });

  final int analyzedCount;
  final int savedCount;
  final int pdfCount;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLow,
      borderRadius: 12,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      child: Row(
        children: [
          Expanded(
            child: _StatCell(
              value: '$analyzedCount',
              labelKey: LocaleKeys.profileStatAnalyzed,
            ),
          ),
          CustomContainer(
            width: 0.002,
            height: 0.04,
            color: colorScheme.outlineVariant.withValues(alpha: 0.3),
          ),
          Expanded(
            child: _StatCell(
              value: '$savedCount',
              labelKey: LocaleKeys.profileStatSaved,
            ),
          ),
          CustomContainer(
            width: 0.002,
            height: 0.04,
            color: colorScheme.outlineVariant.withValues(alpha: 0.3),
          ),
          Expanded(
            child: _StatCell(
              value: '$pdfCount',
              labelKey: LocaleKeys.profileStatPdf,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCell extends StatelessWidget {
  const _StatCell({required this.value, required this.labelKey});

  final String value;
  final String labelKey;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Text(
          value,
          style: textTheme.titleLarge?.copyWith(
            color: colorScheme.onSurface,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          labelKey.tr(),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: textTheme.labelSmall?.copyWith(
            color: colorScheme.outline,
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}
