import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class OnboardingWarningRow extends StatelessWidget {
  const OnboardingWarningRow({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.errorContainer.withValues(alpha: 0.2),
      borderRadius: 16,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CustomContainer(
            width: 0.064,
            height: 0.03,
            color: colorScheme.errorContainer,
            borderRadius: 8,
            alignment: Alignment.center,
            child: Icon(Icons.close, size: 18, color: colorScheme.error),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              LocaleKeys.onboardingMissingInfo.tr(),
              style: textTheme.labelMedium?.copyWith(
                color: colorScheme.error,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
