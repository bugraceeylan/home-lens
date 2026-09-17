import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class AnalyzeCtaButton extends StatelessWidget {
  const AnalyzeCtaButton({required this.onAnalyze, super.key});

  final VoidCallback onAnalyze;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: 0.064,
      color: colorScheme.primaryContainer,
      borderRadius: 12,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      onTap: onAnalyze,
      customBoxShadow: [
        BoxShadow(
          color: colorScheme.primaryContainer.withValues(alpha: 0.35),
          blurRadius: 24,
          offset: const Offset(0, 4),
        ),
      ],
      child: Row(
        children: [
          Icon(
            Icons.analytics,
            size: 22,
            color: colorScheme.onPrimaryContainer,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              LocaleKeys.analyzeCta.tr(),
              style: textTheme.titleLarge?.copyWith(
                color: colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const _CreditCostChip(),
        ],
      ),
    );
  }
}

class _CreditCostChip extends StatelessWidget {
  const _CreditCostChip();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLowest,
      borderRadius: 8,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Row(
        children: [
          CustomContainer(
            width: 0.02,
            height: 0.009,
            color: colorScheme.primaryContainer,
            shape: BoxShape.circle,
          ),
          const SizedBox(width: 6),
          Text(
            LocaleKeys.analyzeCreditCost.tr(),
            style: textTheme.labelMedium?.copyWith(
              color: colorScheme.primaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
