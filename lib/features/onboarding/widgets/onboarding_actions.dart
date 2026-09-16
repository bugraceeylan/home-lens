import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class OnboardingActions extends StatelessWidget {
  const OnboardingActions({
    required this.isLastPage,
    required this.onNext,
    super.key,
  });

  final bool isLastPage;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final label = isLastPage
        ? LocaleKeys.onboardingGetStarted
        : LocaleKeys.onboardingNext;

    return CustomContainer(
      width: 0.9,
      height: 0.06,
      color: colorScheme.primary,
      borderRadius: 12,
      alignment: Alignment.center,
      onTap: onNext,
      child: Text(
        label.tr(),
        style: textTheme.titleMedium?.copyWith(color: colorScheme.onPrimary),
      ),
    );
  }
}
