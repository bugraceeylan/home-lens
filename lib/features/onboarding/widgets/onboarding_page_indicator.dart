import 'package:flutter/material.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class OnboardingPageIndicator extends StatelessWidget {
  const OnboardingPageIndicator({
    required this.pageController,
    required this.count,
    required this.fallbackIndex,
    super.key,
  });

  final PageController pageController;
  final int count;
  final int fallbackIndex;

  static const _gap = 8.0;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListenableBuilder(
      listenable: pageController,
      builder: (context, _) {
        final page = pageController.hasClients
            ? (pageController.page ?? fallbackIndex.toDouble())
            : fallbackIndex.toDouble();

        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var index = 0; index < count; index++) ...[
              if (index > 0) const SizedBox(width: _gap),
              _ExpandingDot(
                expansion: (1 - (page - index).abs()).clamp(0.0, 1.0),
                activeColor: colorScheme.primaryContainer,
                inactiveColor: colorScheme.surfaceContainerHighest,
              ),
            ],
          ],
        );
      },
    );
  }
}

class _ExpandingDot extends StatelessWidget {
  const _ExpandingDot({
    required this.expansion,
    required this.activeColor,
    required this.inactiveColor,
  });

  final double expansion;
  final Color activeColor;
  final Color inactiveColor;

  static const _inactiveWidth = 0.016;
  static const _activeWidth = 0.056;
  static const _dotHeight = 0.007;

  @override
  Widget build(BuildContext context) {
    final width = _inactiveWidth + (_activeWidth - _inactiveWidth) * expansion;
    final color =
        Color.lerp(inactiveColor, activeColor, expansion) ?? activeColor;

    return CustomContainer(
      width: width,
      height: _dotHeight,
      color: color,
      borderRadius: 99,
      customBoxShadow: expansion <= 0
          ? null
          : [
              BoxShadow(
                color: activeColor.withValues(alpha: 0.9 * expansion),
                blurRadius: 10 * expansion,
                spreadRadius: expansion,
              ),
              BoxShadow(
                color: activeColor.withValues(alpha: 0.45 * expansion),
                blurRadius: 18 * expansion,
                spreadRadius: 2 * expansion,
              ),
            ],
    );
  }
}
