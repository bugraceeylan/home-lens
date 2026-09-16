import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:home_lens/core/constants/app_constants.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';
import 'package:home_lens/features/onboarding/widgets/onboarding_page_indicator.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

class OnboardingGlassBottomBar extends StatelessWidget {
  const OnboardingGlassBottomBar({
    required this.pageController,
    required this.pageCount,
    required this.currentIndex,
    required this.isLastPage,
    required this.onNext,
    required this.onGoogleSignIn,
    required this.onPageChanged,
    super.key,
  });

  final PageController pageController;
  final int pageCount;
  final int currentIndex;
  final bool isLastPage;
  final VoidCallback onNext;
  final VoidCallback onGoogleSignIn;
  final ValueChanged<int> onPageChanged;

  static const double reservedHeight = 140;
  static const double lastPageReservedHeight = 208;
  static const double _capsuleHeight = 44;

  static const _barGlass = LiquidGlassSettings(
    glassColor: Color.fromRGBO(255, 255, 255, 0.08),
    thickness: 30,
    blur: 3,
    saturation: 1.2,
    chromaticAberration: GlassDefaults.chromaticAberration,
    refractiveIndex: GlassDefaults.refractiveIndex,
    lightIntensity: GlassDefaults.lightIntensity,
    ambientStrength: 0.15,
  );

  static const _capsuleShape = LiquidRoundedRectangle(
    borderRadius: GlassDefaults.capsuleRadius,
  );

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return GlassIsolationScope(
      defaultQuality: GlassQuality.premium,
      child: Padding(
        padding: EdgeInsets.fromLTRB(20, 0, 20, bottomInset + 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            GlassButton.custom(
              onTap: () => onPageChanged((currentIndex + 1) % pageCount),
              useOwnLayer: true,
              height: _capsuleHeight,
              stretch: 0,
              settings: _barGlass,
              quality: GlassQuality.premium,
              shape: _capsuleShape,
              glowColor: colorScheme.primaryContainer.withValues(alpha: 0.45),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: OnboardingPageIndicator(
                  pageController: pageController,
                  count: pageCount,
                  fallbackIndex: currentIndex,
                ),
              ),
            ),
            const SizedBox(height: 12),
            if (isLastPage)
              _LastPageActions(onStart: onNext, onGoogleSignIn: onGoogleSignIn)
            else
              _ContinueButton(onNext: onNext),
          ],
        ),
      ),
    );
  }
}

class _ContinueButton extends StatelessWidget {
  const _ContinueButton({required this.onNext});

  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return GlassButton.custom(
      onTap: onNext,
      useOwnLayer: true,
      width: double.infinity,
      height: OnboardingGlassBottomBar._capsuleHeight,
      stretch: 0.15,
      settings: OnboardingGlassBottomBar._barGlass,
      quality: GlassQuality.premium,
      shape: OnboardingGlassBottomBar._capsuleShape,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            LocaleKeys.onboardingNext.tr(),
            style: textTheme.labelLarge?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 4),
          Icon(Icons.arrow_forward, size: 18, color: colorScheme.onSurface),
        ],
      ),
    );
  }
}

class _LastPageActions extends StatelessWidget {
  const _LastPageActions({required this.onStart, required this.onGoogleSignIn});

  final VoidCallback onStart;
  final VoidCallback onGoogleSignIn;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: _StartButton(onTap: onStart),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: _GoogleSignInButton(onTap: onGoogleSignIn),
        ),
      ],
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

class _GoogleSignInButton extends StatelessWidget {
  const _GoogleSignInButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: 0.061,
      color: colorScheme.surfaceContainerHigh,
      borderRadius: 16,
      onTap: onTap,
      alignment: Alignment.center,
      border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(AppConstants.iconGoogle, width: 20, height: 20),
          const SizedBox(width: 12),
          Text(
            LocaleKeys.onboardingGoogleSignIn.tr(),
            style: textTheme.labelLarge?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
