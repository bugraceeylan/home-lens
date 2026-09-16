import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/extensions/app_padding_ext.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class OnboardingRequirementCard extends StatelessWidget {
  const OnboardingRequirementCard({super.key});

  static const List<String> _chipKeys = [
    LocaleKeys.onboardingChipLocation,
    LocaleKeys.onboardingChipPrice,
    LocaleKeys.onboardingChipAge,
    LocaleKeys.onboardingChipArea,
    LocaleKeys.onboardingChipDescription,
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainer,
      borderRadius: 16,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomContainer(
                width: 0.064,
                height: 0.03,
                color: colorScheme.primaryContainer.withValues(alpha: 0.2),
                borderRadius: 8,
                alignment: Alignment.center,
                child: Icon(
                  Icons.check,
                  size: 18,
                  color: colorScheme.primaryContainer,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  LocaleKeys.onboardingVisibleInfo.tr(),
                  style: textTheme.labelLarge?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final key in _chipKeys)
                CustomContainer(
                  width: null,
                  height: null,
                  color: colorScheme.surfaceContainerHigh,
                  borderRadius: 999,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: Text(
                    '✓ ${key.tr()}',
                    style: textTheme.labelMedium?.copyWith(
                      color: colorScheme.primary,
                    ),
                  ),
                ),
            ],
          ).only(left: 32),
        ],
      ),
    );
  }
}
