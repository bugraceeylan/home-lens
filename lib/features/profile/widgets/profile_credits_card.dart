import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class ProfileCreditsCard extends StatelessWidget {
  const ProfileCreditsCard({
    required this.creditsRemaining,
    required this.onBuyCredits,
    super.key,
  });

  final int creditsRemaining;
  final VoidCallback onBuyCredits;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLow,
      borderRadius: 12,
      padding: const EdgeInsets.all(14),
      enableBoxShadow: true,
      shadowColor: Colors.black.withValues(alpha: 0.5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomContainer(
                width: 0.082,
                height: 0.038,
                color: colorScheme.surfaceContainerHighest,
                borderRadius: 8,
                alignment: Alignment.center,
                customBoxShadow: [
                  BoxShadow(
                    color: colorScheme.secondary.withValues(alpha: 0.2),
                    blurRadius: 12,
                  ),
                ],
                child: Icon(Icons.bolt, size: 18, color: colorScheme.secondary),
              ),
              const Spacer(),
              Text(
                LocaleKeys.profileCreditsLabel.tr().toUpperCase(),
                style: textTheme.labelSmall?.copyWith(
                  color: colorScheme.primaryContainer,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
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
                '$creditsRemaining',
                style: textTheme.headlineMedium?.copyWith(
                  color: colorScheme.onSurface,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                LocaleKeys.profileCreditsUnit.tr(),
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurface,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          Text(
            LocaleKeys.profileCreditsCaption.tr(),
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 12),
          CustomContainer(
            width: null,
            height: 0.045,
            color: colorScheme.primaryContainer,
            borderRadius: 999,
            onTap: onBuyCredits,
            alignment: Alignment.center,
            customBoxShadow: [
              BoxShadow(
                color: colorScheme.primaryContainer.withValues(alpha: 0.3),
                blurRadius: 12,
              ),
            ],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.add,
                  size: 16,
                  color: colorScheme.onPrimaryContainer,
                ),
                const SizedBox(width: 4),
                Text(
                  LocaleKeys.profileBuyCredits.tr(),
                  style: textTheme.labelMedium?.copyWith(
                    color: colorScheme.onPrimaryContainer,
                    fontWeight: FontWeight.w700,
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
