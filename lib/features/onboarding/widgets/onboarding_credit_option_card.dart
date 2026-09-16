import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class OnboardingCreditOptionCard extends StatelessWidget {
  const OnboardingCreditOptionCard({
    required this.icon,
    required this.titleKey,
    required this.subtitleKey,
    super.key,
  });

  final IconData icon;
  final String titleKey;
  final String subtitleKey;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLow,
      borderRadius: 12,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CustomContainer(
            width: 0.102,
            height: 0.047,
            color: colorScheme.surfaceContainerHigh,
            borderRadius: 12,
            alignment: Alignment.center,
            child: Icon(icon, size: 22, color: colorScheme.primaryContainer),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titleKey.tr(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelLarge?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  subtitleKey.tr(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const _CreditBadge(),
        ],
      ),
    );
  }
}

class _CreditBadge extends StatelessWidget {
  const _CreditBadge();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerHighest,
      borderRadius: 999,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.bolt, size: 14, color: colorScheme.primaryContainer),
          const SizedBox(width: 4),
          Text(
            LocaleKeys.onboardingCredit.tr(),
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.primaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}
