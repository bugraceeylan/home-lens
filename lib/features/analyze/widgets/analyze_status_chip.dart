import 'package:flutter/material.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class AnalyzeStatusChip extends StatelessWidget {
  const AnalyzeStatusChip({
    required this.label,
    this.uppercase = true,
    super.key,
  });

  final String label;
  final bool uppercase;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerHigh,
      borderRadius: 999,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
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
            uppercase ? label.toUpperCase() : label,
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.primaryContainer,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.6,
            ),
          ),
        ],
      ),
    );
  }
}
