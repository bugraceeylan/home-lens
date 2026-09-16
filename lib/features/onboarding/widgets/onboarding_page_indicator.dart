import 'package:flutter/material.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class OnboardingPageIndicator extends StatelessWidget {
  const OnboardingPageIndicator({
    required this.count,
    required this.currentIndex,
    super.key,
  });

  final int count;
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < count; i++) ...[
          if (i > 0) const SizedBox(width: 8),
          CustomContainer(
            width: i == currentIndex ? 0.06 : 0.022,
            height: 0.01,
            color: i == currentIndex
                ? colorScheme.primary
                : colorScheme.outlineVariant,
            borderRadius: 8,
          ),
        ],
      ],
    );
  }
}
