import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class AnalyzeRecommended extends StatelessWidget {
  const AnalyzeRecommended({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainer,
      borderRadius: 16,
      padding: const EdgeInsets.all(16),
      enableBoxShadow: true,
      shadowColor: Colors.black.withValues(alpha: 0.18),
      child: const Column(
        children: [
          _RecommendedHeader(),
          SizedBox(height: 10),
          _RecommendedGrid(),
          SizedBox(height: 10),
          _RecommendedFootnote(),
        ],
      ),
    );
  }
}

class _RecommendedHeader extends StatelessWidget {
  const _RecommendedHeader();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Icon(Icons.info_outline, size: 18, color: colorScheme.primaryContainer),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            LocaleKeys.analyzeRecommendedTitle.tr().toUpperCase(),
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.primary,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
            ),
          ),
        ),
        Text(
          LocaleKeys.analyzeRecommendedAccuracy.tr(),
          style: textTheme.labelSmall?.copyWith(
            color: colorScheme.primaryContainer,
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _RecommendedGrid extends StatelessWidget {
  const _RecommendedGrid();

  static const List<(IconData, String, bool)> _items = [
    (Icons.sell_outlined, LocaleKeys.analyzeRecPrice, false),
    (Icons.map_outlined, LocaleKeys.analyzeRecMap, true),
    (Icons.apartment_outlined, LocaleKeys.analyzeRecAge, false),
    (Icons.square_foot, LocaleKeys.analyzeRecArea, false),
    (Icons.description_outlined, LocaleKeys.analyzeRecDeed, false),
    (Icons.photo_outlined, LocaleKeys.analyzeRecPhotos, false),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _Chip(item: _items[0])),
            const SizedBox(width: 8),
            Expanded(child: _Chip(item: _items[1])),
            const SizedBox(width: 8),
            Expanded(child: _Chip(item: _items[2])),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(child: _Chip(item: _items[3])),
            const SizedBox(width: 8),
            Expanded(child: _Chip(item: _items[4])),
            const SizedBox(width: 8),
            Expanded(child: _Chip(item: _items[5])),
          ],
        ),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.item});

  final (IconData, String, bool) item;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final highlighted = item.$3;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLow,
      borderRadius: 8,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      border: highlighted
          ? Border.all(
              color: colorScheme.primaryContainer.withValues(alpha: 0.3),
            )
          : null,
      child: Row(
        children: [
          Icon(
            Icons.check_circle,
            size: 14,
            color: colorScheme.primaryContainer,
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              item.$2.tr(),
              overflow: TextOverflow.ellipsis,
              style: textTheme.bodySmall?.copyWith(
                color: highlighted
                    ? colorScheme.primaryContainer
                    : colorScheme.onSurface,
                fontSize: 11,
                fontWeight: highlighted ? FontWeight.w500 : FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RecommendedFootnote extends StatelessWidget {
  const _RecommendedFootnote();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: Colors.transparent,
      padding: const EdgeInsets.only(top: 8),
      border: Border(
        top: BorderSide(
          color: colorScheme.outlineVariant.withValues(alpha: 0.3),
        ),
      ),
      child: Text(
        LocaleKeys.analyzeRecommendedFootnote.tr(),
        style: textTheme.labelSmall?.copyWith(
          color: colorScheme.onSurfaceVariant,
          fontSize: 10,
        ),
      ),
    );
  }
}
