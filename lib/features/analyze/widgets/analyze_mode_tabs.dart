import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class AnalyzeModeTabs extends StatelessWidget {
  const AnalyzeModeTabs({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLow,
      borderRadius: 12,
      padding: const EdgeInsets.all(4),
      child: const Row(
        children: [
          Expanded(child: _ListingTab()),
          SizedBox(width: 4),
          Expanded(child: _CompareTab()),
        ],
      ),
    );
  }
}

class _ListingTab extends StatelessWidget {
  const _ListingTab();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.primaryContainer,
      borderRadius: 8,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.home, size: 18, color: colorScheme.onPrimaryContainer),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              LocaleKeys.analyzeModeListing.tr(),
              overflow: TextOverflow.ellipsis,
              style: textTheme.titleMedium?.copyWith(
                color: colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CompareTab extends StatelessWidget {
  const _CompareTab();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Tooltip(
      message: LocaleKeys.analyzeComingSoon.tr(),
      child: Opacity(
        opacity: 0.8,
        child: CustomContainer(
          width: null,
          height: null,
          color: colorScheme.surfaceContainer,
          borderRadius: 8,
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.lock, size: 16, color: colorScheme.onSurfaceVariant),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  LocaleKeys.analyzeModeCompare.tr(),
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
