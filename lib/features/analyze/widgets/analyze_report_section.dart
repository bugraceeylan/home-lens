import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class AnalyzeReportSection extends StatelessWidget {
  const AnalyzeReportSection({
    required this.icon,
    required this.titleKey,
    required this.child,
    this.iconColor,
    this.trailing,
    super.key,
  });

  final IconData icon;
  final String titleKey;
  final Color? iconColor;
  final Widget? trailing;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainer,
      borderRadius: 12,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                size: 20,
                color: iconColor ?? colorScheme.primaryContainer,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  titleKey.tr(),
                  style: textTheme.titleMedium?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              ?trailing,
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}
