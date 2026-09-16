import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';
import 'package:home_lens/features/onboarding/widgets/onboarding_glass_bottom_bar.dart';
import 'package:home_lens/features/onboarding/widgets/onboarding_requirement_card.dart';
import 'package:home_lens/features/onboarding/widgets/onboarding_scan_preview.dart';
import 'package:home_lens/features/onboarding/widgets/onboarding_warning_row.dart';

class OnboardingAnalysisTipsPage extends StatelessWidget {
  const OnboardingAnalysisTipsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      physics: AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
      padding: EdgeInsets.only(bottom: OnboardingGlassBottomBar.reservedHeight),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          OnboardingScanPreview(),
          SizedBox(height: 24),
          Align(alignment: Alignment.centerLeft, child: _TipsBadge()),
          SizedBox(height: 16),
          _TipsTitle(),
          SizedBox(height: 12),
          _TipsSubtitle(),
          SizedBox(height: 16),
          OnboardingRequirementCard(),
          SizedBox(height: 12),
          OnboardingWarningRow(),
          SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _TipsBadge extends StatelessWidget {
  const _TipsBadge();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.onPrimaryContainer.withValues(alpha: 0.24),
      borderRadius: 999,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomContainer(
            width: 0.015,
            height: 0.007,
            color: colorScheme.primaryContainer,
            shape: BoxShape.circle,
          ),
          const SizedBox(width: 6),
          Text(
            LocaleKeys.onboardingTipsBadge.tr(),
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.primaryContainer,
              letterSpacing: 1.4,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _TipsTitle extends StatelessWidget {
  const _TipsTitle();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Text.rich(
      TextSpan(
        style: textTheme.headlineLarge?.copyWith(color: colorScheme.onSurface),
        children: [
          TextSpan(text: LocaleKeys.onboardingTipsTitle.tr()),
          TextSpan(
            text: LocaleKeys.onboardingTipsTitleAccent.tr(),
            style: TextStyle(
              color: colorScheme.primaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _TipsSubtitle extends StatelessWidget {
  const _TipsSubtitle();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Text(
      LocaleKeys.onboardingTipsSubtitle.tr(),
      style: textTheme.bodyMedium?.copyWith(
        color: colorScheme.onSurfaceVariant,
      ),
    );
  }
}
