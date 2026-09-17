import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/constants/app_constants.dart';
import 'package:home_lens/core/extensions/size_config_ext.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';
import 'package:home_lens/features/auth/widgets/auth_provider_buttons.dart';
import 'package:home_lens/features/onboarding/widgets/onboarding_credit_option_card.dart';
import 'package:home_lens/features/onboarding/widgets/onboarding_glass_bottom_bar.dart';

class OnboardingGetStartedPage extends StatelessWidget {
  const OnboardingGetStartedPage({
    required this.onStart,
    required this.onGoogleSignIn,
    required this.onAppleSignIn,
    required this.onGuest,
    super.key,
  });

  final VoidCallback onStart;
  final VoidCallback onGoogleSignIn;
  final VoidCallback onAppleSignIn;
  final VoidCallback onGuest;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(
        parent: BouncingScrollPhysics(),
      ),
      padding: const EdgeInsets.only(
        bottom: OnboardingGlassBottomBar.indicatorReservedHeight,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _AdvisorHero(),
          const SizedBox(height: 24),
          const Align(
            alignment: Alignment.centerLeft,
            child: _GetStartedBadge(),
          ),
          const SizedBox(height: 16),
          const _GetStartedHeading(),
          const SizedBox(height: 12),
          const _GetStartedSubtitle(),
          const SizedBox(height: 16),
          const _CreditOptions(),
          const SizedBox(height: 24),
          _StartButton(onTap: onStart),
          const SizedBox(height: 12),
          AuthProviderButtons(
            onGoogle: onGoogleSignIn,
            onApple: onAppleSignIn,
            onGuest: onGuest,
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _StartButton extends StatelessWidget {
  const _StartButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: 0.061,
      color: colorScheme.primaryContainer,
      borderRadius: 16,
      onTap: onTap,
      alignment: Alignment.center,
      customBoxShadow: [
        BoxShadow(
          color: colorScheme.primaryContainer.withValues(alpha: 0.4),
          blurRadius: 24,
        ),
      ],
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            LocaleKeys.onboardingGetStarted.tr(),
            style: textTheme.labelLarge?.copyWith(
              color: colorScheme.onPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(width: 4),
          Icon(Icons.arrow_forward, size: 20, color: colorScheme.onPrimary),
        ],
      ),
    );
  }
}

class _AdvisorHero extends StatelessWidget {
  const _AdvisorHero();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CustomContainer(
      width: null,
      height: 0.32,
      color: colorScheme.surfaceContainerLow,
      borderRadius: 16,
      clipBehavior: Clip.hardEdge,
      enableBoxShadow: true,
      shadowColor: Colors.black.withValues(alpha: 0.45),
      child: const Stack(
        fit: StackFit.expand,
        children: [
          Positioned(top: -40, left: 0, right: 0, child: _AdvisorGlow()),
          _AdvisorPortrait(),
          Align(alignment: Alignment.bottomCenter, child: _AdvisorFade()),
        ],
      ),
    );
  }
}

class _AdvisorGlow extends StatelessWidget {
  const _AdvisorGlow();

  @override
  Widget build(BuildContext context) {
    final glow = Theme.of(context).colorScheme.primaryContainer;

    return IgnorePointer(
      child: Center(
        child: CustomContainer(
          width: 0.64,
          height: 0.3,
          color: glow.withValues(alpha: 0.15),
          shape: BoxShape.circle,
          customBoxShadow: [
            BoxShadow(color: glow.withValues(alpha: 0.22), blurRadius: 64),
          ],
        ),
      ),
    );
  }
}

class _AdvisorPortrait extends StatelessWidget {
  const _AdvisorPortrait();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset(
        AppConstants.onboardingAdvisorAsset,
        width: 0.64.w(),
        height: 0.3.h(),
        fit: BoxFit.contain,
      ),
    );
  }
}

class _AdvisorFade extends StatelessWidget {
  const _AdvisorFade();

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.surfaceContainerLow;

    return IgnorePointer(
      child: CustomContainer(
        width: null,
        height: 0.075,
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [
            color,
            color.withValues(alpha: 0.6),
            color.withValues(alpha: 0),
          ],
        ),
      ),
    );
  }
}

class _GetStartedBadge extends StatelessWidget {
  const _GetStartedBadge();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.onTertiaryContainer.withValues(alpha: 0.3),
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
            LocaleKeys.onboardingGetStartedBadge.tr(),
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

class _GetStartedHeading extends StatelessWidget {
  const _GetStartedHeading();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Text.rich(
      TextSpan(
        style: textTheme.headlineLarge?.copyWith(
          color: colorScheme.onSurface,
          fontWeight: FontWeight.w700,
        ),
        children: [
          TextSpan(text: LocaleKeys.onboardingGetStartedHeading.tr()),
          TextSpan(
            text: '\n${LocaleKeys.onboardingGetStartedHeadingAccent.tr()}',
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

class _GetStartedSubtitle extends StatelessWidget {
  const _GetStartedSubtitle();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Text(
      LocaleKeys.onboardingGetStartedSubtitle.tr(),
      style: textTheme.bodyMedium?.copyWith(
        color: colorScheme.onSurfaceVariant,
      ),
    );
  }
}

class _CreditOptions extends StatelessWidget {
  const _CreditOptions();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        OnboardingCreditOptionCard(
          icon: Icons.search,
          titleKey: LocaleKeys.onboardingGetStartedListingTitle,
          subtitleKey: LocaleKeys.onboardingGetStartedListingSubtitle,
        ),
        SizedBox(height: 8),
        OnboardingCreditOptionCard(
          icon: Icons.balance,
          titleKey: LocaleKeys.onboardingGetStartedQuakeTitle,
          subtitleKey: LocaleKeys.onboardingGetStartedQuakeSubtitle,
        ),
      ],
    );
  }
}
