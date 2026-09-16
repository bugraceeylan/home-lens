import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/extensions/size_config_ext.dart';
import 'package:home_lens/core/widgets/custom_container.dart';
import 'package:home_lens/features/onboarding/viewmodels/onboarding_page_data.dart';

class OnboardingPageContent extends StatelessWidget {
  const OnboardingPageContent({required this.page, super.key});

  final OnboardingPageData page;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CustomContainer(
          width: 0.72,
          height: 0.32,
          color: colorScheme.primaryContainer,
          borderRadius: 24,
          alignment: Alignment.center,
          child: Icon(
            _iconFor(page.illustration),
            size: 0.18.w(),
            color: colorScheme.onPrimaryContainer,
          ),
        ),
        const SizedBox(height: 32),
        Text(
          page.titleKey.tr(),
          textAlign: TextAlign.center,
          style: textTheme.headlineSmall?.copyWith(
            color: colorScheme.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          page.subtitleKey.tr(),
          textAlign: TextAlign.center,
          style: textTheme.bodyLarge?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  IconData _iconFor(OnboardingIllustration illustration) {
    return switch (illustration) {
      OnboardingIllustration.inspect => Icons.home_work_outlined,
      OnboardingIllustration.capture => Icons.photo_camera_outlined,
      OnboardingIllustration.report => Icons.fact_check_outlined,
    };
  }
}
