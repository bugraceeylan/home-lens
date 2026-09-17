import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class AnalyzeProgressStatus extends StatelessWidget {
  const AnalyzeProgressStatus({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Center(child: _LiveBadge()),
        SizedBox(height: 24),
      ],
    );
  }
}

class _LiveBadge extends StatelessWidget {
  const _LiveBadge();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerHigh.withValues(alpha: 0.9),
      borderRadius: 999,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      enableBoxShadow: true,
      shadowColor: Colors.black.withValues(alpha: 0.25),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomContainer(
            width: 0.025,
            height: 0.012,
            color: colorScheme.primaryContainer,
            shape: BoxShape.circle,
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              LocaleKeys.analyzeProgressLive.tr().toUpperCase(),
              overflow: TextOverflow.ellipsis,
              style: textTheme.labelSmall?.copyWith(
                color: colorScheme.primaryContainer,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
              ),
            ),
          ),
          Text(
            '  •  ',
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
            ),
          ),
          Text(
            LocaleKeys.analyzeProgressVersion.tr().toUpperCase(),
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
              fontSize: 10,
              fontFamily: 'Courier',
            ),
          ),
        ],
      ),
    );
  }
}

class AnalyzeProgressHeadline extends StatelessWidget {
  const AnalyzeProgressHeadline({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Text(
          LocaleKeys.analyzeProgressTitle.tr(),
          textAlign: TextAlign.center,
          style: textTheme.titleLarge?.copyWith(
            color: colorScheme.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          LocaleKeys.analyzeProgressSubtitle.tr(),
          textAlign: TextAlign.center,
          style: textTheme.bodySmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class AnalyzeProgressWarning extends StatelessWidget {
  const AnalyzeProgressWarning({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerHigh.withValues(alpha: 0.8),
      borderRadius: 16,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
      enableBoxShadow: true,
      shadowColor: Colors.black.withValues(alpha: 0.2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomContainer(
            width: 0.01,
            height: 0.07,
            color: colorScheme.secondaryContainer,
            borderRadius: 999,
          ),
          const SizedBox(width: 12),
          CustomContainer(
            width: 0.082,
            height: 0.038,
            color: colorScheme.secondaryContainer.withValues(alpha: 0.2),
            borderRadius: 12,
            alignment: Alignment.center,
            child: Icon(
              Icons.warning_amber,
              size: 18,
              color: colorScheme.secondary,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  LocaleKeys.analyzeProgressStayTitle.tr(),
                  style: textTheme.titleMedium?.copyWith(
                    color: colorScheme.secondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  LocaleKeys.analyzeProgressStayBody.tr(),
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
