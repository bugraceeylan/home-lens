import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

class OnboardingGlassBottomBar extends StatelessWidget {
  const OnboardingGlassBottomBar({
    required this.pageCount,
    required this.currentIndex,
    required this.isLastPage,
    required this.onNext,
    required this.onPageChanged,
    super.key,
  });

  final int pageCount;
  final int currentIndex;
  final bool isLastPage;
  final VoidCallback onNext;
  final ValueChanged<int> onPageChanged;

  static const double reservedHeight = 140;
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
    final textTheme = Theme.of(context).textTheme;
    final label = isLastPage
        ? LocaleKeys.onboardingGetStarted
        : LocaleKeys.onboardingNext;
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
                child: _OnboardingSegmentDots(
                  count: pageCount,
                  currentIndex: currentIndex,
                  activeColor: colorScheme.primaryContainer,
                  inactiveColor: colorScheme.onSurface.withValues(alpha: 0.28),
                ),
              ),
            ),
            const SizedBox(height: 12),
            GlassButton.custom(
              onTap: onNext,
              useOwnLayer: true,
              width: double.infinity,
              height: _capsuleHeight,
              stretch: 0.15,
              settings: _barGlass,
              quality: GlassQuality.premium,
              shape: _capsuleShape,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    label.tr(),
                    style: textTheme.labelLarge?.copyWith(
                      color: colorScheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.arrow_forward,
                    size: 18,
                    color: colorScheme.onSurface,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingSegmentDots extends StatelessWidget {
  const _OnboardingSegmentDots({
    required this.count,
    required this.currentIndex,
    required this.activeColor,
    required this.inactiveColor,
  });

  final int count;
  final int currentIndex;
  final Color activeColor;
  final Color inactiveColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var index = 0; index < count; index++) ...[
          if (index > 0) const SizedBox(width: 8),
          _OnboardingSegmentDot(
            isActive: index == currentIndex,
            activeColor: activeColor,
            inactiveColor: inactiveColor,
          ),
        ],
      ],
    );
  }
}

class _OnboardingSegmentDot extends StatelessWidget {
  const _OnboardingSegmentDot({
    required this.isActive,
    required this.activeColor,
    required this.inactiveColor,
  });

  final bool isActive;
  final Color activeColor;
  final Color inactiveColor;

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      width: isActive ? 0.056 : 0.016,
      height: isActive ? 0.008 : 0.007,
      color: isActive ? activeColor : inactiveColor,
      borderRadius: 99,
      shape: isActive ? BoxShape.rectangle : BoxShape.circle,
      customBoxShadow: isActive
          ? [
              BoxShadow(
                color: activeColor.withValues(alpha: 0.9),
                blurRadius: 10,
                spreadRadius: 1,
              ),
              BoxShadow(
                color: activeColor.withValues(alpha: 0.45),
                blurRadius: 18,
                spreadRadius: 2,
              ),
            ]
          : null,
    );
  }
}
