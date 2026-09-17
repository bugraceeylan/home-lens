import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/features/onboarding/widgets/onboarding_page_indicator.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

class OnboardingGlassBottomBar extends StatelessWidget {
  const OnboardingGlassBottomBar({
    required this.pageController,
    required this.pageCount,
    required this.currentIndex,
    required this.isLastPage,
    required this.onNext,
    required this.onPageChanged,
    super.key,
  });

  final PageController pageController;
  final int pageCount;
  final int currentIndex;
  final bool isLastPage;
  final VoidCallback onNext;
  final ValueChanged<int> onPageChanged;

  static const double reservedHeight = 140;
  static const double indicatorReservedHeight = 88;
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
            if (!isLastPage) ...[
              const SizedBox(height: 12),
              _ContinueButton(onNext: onNext),
            ],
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
