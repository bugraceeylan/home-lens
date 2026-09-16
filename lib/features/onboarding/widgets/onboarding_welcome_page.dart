import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';
import 'package:home_lens/features/onboarding/widgets/onboarding_analysis_snapshot_card.dart';
import 'package:home_lens/features/onboarding/widgets/onboarding_glass_bottom_bar.dart';

class OnboardingWelcomePage extends StatelessWidget {
  const OnboardingWelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      physics: AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
      padding: EdgeInsets.only(bottom: OnboardingGlassBottomBar.reservedHeight),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          OnboardingAnalysisSnapshotCard(),
          SizedBox(height: 24),
          Align(alignment: Alignment.centerLeft, child: _WelcomeBadge()),
          SizedBox(height: 16),
          _WelcomeTitle(),
          SizedBox(height: 12),
          _WelcomeSubtitle(),
          SizedBox(height: 16),
          _WelcomeFeatureRow(),
          SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _WelcomeBadge extends StatelessWidget {
  const _WelcomeBadge();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.onPrimaryContainer,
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
            LocaleKeys.onboardingWelcomeBadge.tr(),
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

class _WelcomeTitle extends StatelessWidget {
  const _WelcomeTitle();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Text.rich(
      TextSpan(
        style: textTheme.headlineLarge?.copyWith(color: colorScheme.onSurface),
        children: [
          TextSpan(text: LocaleKeys.onboardingWelcomeTitle.tr()),
          TextSpan(
            text: LocaleKeys.onboardingWelcomeTitleAccent.tr(),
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

class _WelcomeSubtitle extends StatelessWidget {
  const _WelcomeSubtitle();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Text(
      LocaleKeys.onboardingWelcomeSubtitle.tr(),
      style: textTheme.bodyMedium?.copyWith(
        color: colorScheme.onSurfaceVariant,
      ),
    );
  }
}

class _WelcomeFeatureRow extends StatelessWidget {
  const _WelcomeFeatureRow();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: _WelcomeFeatureChip(
            icon: Icons.document_scanner,
            labelKey: LocaleKeys.onboardingWelcomeOcr,
          ),
        ),
        SizedBox(width: 8),
        Expanded(
          child: _WelcomeFeatureChip(
            icon: Icons.query_stats,
            labelKey: LocaleKeys.onboardingWelcomeLiveValuation,
          ),
        ),
      ],
    );
  }
}

class _WelcomeFeatureChip extends StatelessWidget {
  const _WelcomeFeatureChip({required this.icon, required this.labelKey});

  final IconData icon;
  final String labelKey;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerHigh.withValues(alpha: 0.6),
      borderRadius: 8,
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          Icon(icon, size: 18, color: colorScheme.primaryContainer),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              labelKey.tr(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.labelMedium?.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
