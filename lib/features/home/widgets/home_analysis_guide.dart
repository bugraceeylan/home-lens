import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class HomeAnalysisGuide extends StatelessWidget {
  const HomeAnalysisGuide({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [_GuideHeader(), SizedBox(height: 8), _GuideCard()],
    );
  }
}

class _GuideHeader extends StatelessWidget {
  const _GuideHeader();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Expanded(
          child: Text(
            LocaleKeys.homeHowToAnalyze.tr(),
            style: textTheme.titleLarge?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Icon(Icons.psychology, size: 16, color: colorScheme.primaryContainer),
        const SizedBox(width: 4),
        Text(
          LocaleKeys.homeOcrInsight.tr(),
          style: textTheme.labelSmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
            fontSize: 10,
          ),
        ),
      ],
    );
  }
}

class _GuideCard extends StatelessWidget {
  const _GuideCard();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLow,
      borderRadius: 12,
      padding: const EdgeInsets.all(16),
      enableBoxShadow: true,
      shadowColor: Colors.black.withValues(alpha: 0.25),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _GuideTitleRow(),
          SizedBox(height: 16),
          _DetectionList(),
          SizedBox(height: 16),
          _GuideChips(),
          SizedBox(height: 12),
          _GuideFootnote(),
        ],
      ),
    );
  }
}

class _GuideTitleRow extends StatelessWidget {
  const _GuideTitleRow();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Expanded(
          child: Text(
            LocaleKeys.homeAccurateAi.tr(),
            style: textTheme.titleMedium?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        CustomContainer(
          width: null,
          height: null,
          color: colorScheme.primaryContainer.withValues(alpha: 0.1),
          borderRadius: 999,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          child: Text(
            LocaleKeys.homeThreeParams.tr(),
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.primaryContainer,
              fontSize: 10,
            ),
          ),
        ),
      ],
    );
  }
}

class _DetectionList extends StatelessWidget {
  const _DetectionList();

  static const List<(String, String)> _rows = [
    (LocaleKeys.homeParamPriceValue, LocaleKeys.homeParamPriceLabel),
    (LocaleKeys.homeParamAgeValue, LocaleKeys.homeParamAgeLabel),
    (LocaleKeys.homeParamAreaValue, LocaleKeys.homeParamAreaLabel),
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLowest,
      borderRadius: 8,
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          for (var index = 0; index < _rows.length; index++) ...[
            if (index > 0) const SizedBox(height: 10),
            _DetectionRow(valueKey: _rows[index].$1, labelKey: _rows[index].$2),
          ],
        ],
      ),
    );
  }
}

class _DetectionRow extends StatelessWidget {
  const _DetectionRow({required this.valueKey, required this.labelKey});

  final String valueKey;
  final String labelKey;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainer,
      borderRadius: 4,
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          CustomContainer(
            width: 0.02,
            height: 0.009,
            color: colorScheme.primaryContainer,
            shape: BoxShape.circle,
            customBoxShadow: [
              BoxShadow(
                color: colorScheme.primaryContainer.withValues(alpha: 0.8),
                blurRadius: 6,
              ),
            ],
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              valueKey.tr(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.labelMedium?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          CustomContainer(
            width: null,
            height: null,
            color: colorScheme.primaryContainer.withValues(alpha: 0.15),
            borderRadius: 4,
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            child: Text(
              labelKey.tr(),
              style: textTheme.labelSmall?.copyWith(
                color: colorScheme.primaryContainer,
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GuideChips extends StatelessWidget {
  const _GuideChips();

  static const List<String> _keys = [
    LocaleKeys.homeChipPriceDistrict,
    LocaleKeys.homeChipAge,
    LocaleKeys.homeChipArea,
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [for (final key in _keys) _GuideChip(labelKey: key)],
    );
  }
}

class _GuideChip extends StatelessWidget {
  const _GuideChip({required this.labelKey});

  final String labelKey;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerHigh,
      borderRadius: 999,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.check_circle,
            size: 14,
            color: colorScheme.primaryContainer,
          ),
          const SizedBox(width: 6),
          Text(
            labelKey.tr(),
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurface,
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _GuideFootnote extends StatelessWidget {
  const _GuideFootnote();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.info_outline, size: 18, color: colorScheme.primaryContainer),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            LocaleKeys.homeGuideFootnote.tr(),
            style: textTheme.labelMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}
