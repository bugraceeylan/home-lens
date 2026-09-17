import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class HomeQuickActions extends StatelessWidget {
  const HomeQuickActions({
    required this.onNewAnalysis,
    required this.onAfadQuery,
    super.key,
  });

  final VoidCallback onNewAnalysis;
  final VoidCallback onAfadQuery;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const _QuickActionsHeader(),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(child: _NewAnalysisCard(onTap: onNewAnalysis)),
            const SizedBox(width: 8),
            Expanded(child: _AfadQueryCard(onTap: onAfadQuery)),
          ],
        ),
      ],
    );
  }
}

class _QuickActionsHeader extends StatelessWidget {
  const _QuickActionsHeader();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Expanded(
          child: Text(
            LocaleKeys.homeQuickActions.tr(),
            style: textTheme.titleLarge?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Icon(Icons.bolt, size: 14, color: colorScheme.primaryContainer),
        const SizedBox(width: 4),
        Text(
          LocaleKeys.homeAiActive.tr().toUpperCase(),
          style: textTheme.labelSmall?.copyWith(
            color: colorScheme.primaryContainer,
            letterSpacing: 0.8,
          ),
        ),
      ],
    );
  }
}

class _NewAnalysisCard extends StatelessWidget {
  const _NewAnalysisCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: 0.197,
      color: colorScheme.primaryContainer,
      borderRadius: 12,
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      clipBehavior: Clip.hardEdge,
      customBoxShadow: [
        BoxShadow(
          color: colorScheme.primaryContainer.withValues(alpha: 0.3),
          blurRadius: 28,
          offset: const Offset(0, 12),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomContainer(
                width: 0.102,
                height: 0.047,
                color: colorScheme.surfaceContainerLowest.withValues(
                  alpha: 0.15,
                ),
                borderRadius: 8,
                alignment: Alignment.center,
                child: Icon(
                  Icons.document_scanner,
                  size: 24,
                  color: colorScheme.onPrimaryContainer,
                ),
              ),
              const Spacer(),
              CustomContainer(
                width: 0.072,
                height: 0.033,
                color: colorScheme.surfaceContainerLowest,
                shape: BoxShape.circle,
                alignment: Alignment.center,
                child: Icon(
                  Icons.arrow_forward,
                  size: 16,
                  color: colorScheme.primaryContainer,
                ),
              ),
            ],
          ),
          const Spacer(),
          Text(
            LocaleKeys.homeNewAnalysis.tr(),
            style: textTheme.titleMedium?.copyWith(
              color: colorScheme.onPrimaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            LocaleKeys.homeNewAnalysisSubtitle.tr(),
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.onPrimaryContainer.withValues(alpha: 0.85),
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _AfadQueryCard extends StatelessWidget {
  const _AfadQueryCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: 0.197,
      color: colorScheme.surfaceContainerHigh,
      borderRadius: 12,
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomContainer(
                width: 0.102,
                height: 0.047,
                color: colorScheme.surfaceContainerHighest,
                borderRadius: 8,
                alignment: Alignment.center,
                child: Icon(
                  Icons.radar,
                  size: 24,
                  color: colorScheme.primaryContainer,
                ),
              ),
              const Spacer(),
              CustomContainer(
                width: null,
                height: null,
                color: colorScheme.surfaceContainer,
                borderRadius: 4,
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                child: Text(
                  LocaleKeys.homeAfadVersion.tr(),
                  style: textTheme.labelSmall?.copyWith(
                    color: colorScheme.primaryContainer,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const Spacer(),
          Text(
            LocaleKeys.homeAfadQuery.tr(),
            style: textTheme.titleMedium?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            LocaleKeys.homeAfadQuerySubtitle.tr(),
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}
