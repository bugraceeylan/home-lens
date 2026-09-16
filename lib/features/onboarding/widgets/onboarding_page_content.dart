import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/extensions/size_config_ext.dart';
import 'package:home_lens/core/widgets/custom_container.dart';
import 'package:home_lens/features/onboarding/viewmodels/onboarding_page_data.dart';
import 'package:home_lens/features/onboarding/widgets/onboarding_glass_bottom_bar.dart';

class OnboardingPageContent extends StatelessWidget {
  const OnboardingPageContent({required this.page, super.key});

  final OnboardingPageData page;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(
        parent: BouncingScrollPhysics(),
      ),
      padding: const EdgeInsets.only(
        bottom: OnboardingGlassBottomBar.reservedHeight,
      ),
      child: Column(
        children: [
          CustomContainer(
            width: 0.72,
            height: 0.28,
            color: colorScheme.surfaceContainerLow,
            borderRadius: 16,
            alignment: Alignment.center,
            child: Icon(
              _iconFor(page.kind),
              size: 0.16.w(),
              color: colorScheme.primaryContainer,
            ),
          ),
          const SizedBox(height: 32),
          Text(
            page.titleKey.tr(),
            textAlign: TextAlign.center,
            style: textTheme.headlineLarge,
          ),
          const SizedBox(height: 12),
          Text(
            page.subtitleKey.tr(),
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  IconData _iconFor(OnboardingPageKind kind) {
    return switch (kind) {
      OnboardingPageKind.welcome => Icons.auto_awesome_outlined,
      OnboardingPageKind.analysisTips => Icons.analytics_outlined,
      OnboardingPageKind.reportContents => Icons.assignment_outlined,
      OnboardingPageKind.capture => Icons.photo_camera_outlined,
      OnboardingPageKind.report => Icons.fact_check_outlined,
      OnboardingPageKind.alerts => Icons.notifications_active_outlined,
    };
  }
}
