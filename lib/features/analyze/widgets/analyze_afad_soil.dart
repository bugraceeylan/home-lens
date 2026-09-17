import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';
import 'package:home_lens/features/analyze/widgets/analyze_report_section.dart';

class AnalyzeAfadSoil extends StatelessWidget {
  const AnalyzeAfadSoil({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AnalyzeReportSection(
      icon: Icons.public,
      titleKey: LocaleKeys.analyzeAfadSoilTitle,
      trailing: CustomContainer(
        width: null,
        height: null,
        color: colorScheme.surfaceContainerHighest,
        borderRadius: 6,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        child: Text(
          LocaleKeys.analyzeAfadSoilBadge.tr().toUpperCase(),
          style: textTheme.labelSmall?.copyWith(
            color: colorScheme.primaryContainer,
            fontFamily: 'Courier',
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      child: const Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _SoilSpec(
                  labelKey: LocaleKeys.analyzeAfadSoilClassLabel,
                  valueKey: LocaleKeys.analyzeAfadSoilClassValue,
                  captionKey: LocaleKeys.analyzeAfadSoilClassCaption,
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: _SoilSpec(
                  labelKey: LocaleKeys.analyzeAfadVsLabel,
                  valueKey: LocaleKeys.analyzeAfadVsValue,
                  captionKey: LocaleKeys.analyzeAfadVsCaption,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          _LiquefactionRow(),
          SizedBox(height: 12),
          _StrataList(),
        ],
      ),
    );
  }
}

class _SoilSpec extends StatelessWidget {
  const _SoilSpec({
    required this.labelKey,
    required this.valueKey,
    required this.captionKey,
  });

  final String labelKey;
  final String valueKey;
  final String captionKey;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLowest,
      borderRadius: 8,
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            labelKey.tr().toUpperCase(),
            style: textTheme.labelSmall?.copyWith(color: colorScheme.outline),
          ),
          const SizedBox(height: 4),
          Text(
            valueKey.tr(),
            style: textTheme.titleMedium?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w600,
              fontFamily: 'Courier',
            ),
          ),
          const SizedBox(height: 2),
          Text(
            captionKey.tr(),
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

class _LiquefactionRow extends StatelessWidget {
  const _LiquefactionRow();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerHigh,
      borderRadius: 8,
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          Icon(Icons.water_drop, size: 18, color: colorScheme.primaryContainer),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              LocaleKeys.analyzeAfadLiqLabel.tr(),
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
          ),
          Text(
            LocaleKeys.analyzeAfadLiqValue.tr(),
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.primaryContainer,
              fontFamily: 'Courier',
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _StrataList extends StatelessWidget {
  const _StrataList();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LocaleKeys.analyzeAfadStrataTitle.tr().toUpperCase(),
          style: textTheme.labelSmall?.copyWith(
            color: colorScheme.outline,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.6,
          ),
        ),
        const SizedBox(height: 8),
        const _LayerRow(
          depthKey: LocaleKeys.analyzeAfadLayer1Depth,
          nameKey: LocaleKeys.analyzeAfadLayer1Name,
          accent: _LayerAccent.muted,
        ),
        const SizedBox(height: 6),
        const _LayerRow(
          depthKey: LocaleKeys.analyzeAfadLayer2Depth,
          nameKey: LocaleKeys.analyzeAfadLayer2Name,
          accent: _LayerAccent.mid,
        ),
        const SizedBox(height: 6),
        const _LayerRow(
          depthKey: LocaleKeys.analyzeAfadLayer3Depth,
          nameKey: LocaleKeys.analyzeAfadLayer3Name,
          captionKey: LocaleKeys.analyzeAfadLayer3Caption,
          accent: _LayerAccent.active,
        ),
      ],
    );
  }
}

enum _LayerAccent { muted, mid, active }

class _LayerRow extends StatelessWidget {
  const _LayerRow({
    required this.depthKey,
    required this.nameKey,
    required this.accent,
    this.captionKey,
  });

  final String depthKey;
  final String nameKey;
  final String? captionKey;
  final _LayerAccent accent;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isActive = accent == _LayerAccent.active;
    final dotColor = switch (accent) {
      _LayerAccent.muted => colorScheme.surfaceContainerHighest,
      _LayerAccent.mid => colorScheme.outline,
      _LayerAccent.active => colorScheme.primaryContainer,
    };

    return CustomContainer(
      width: null,
      height: null,
      color: isActive
          ? colorScheme.surfaceContainerHigh
          : colorScheme.surfaceContainerLowest,
      borderRadius: 8,
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          CustomContainer(
            width: 0.015,
            height: 0.007,
            color: dotColor,
            shape: BoxShape.circle,
          ),
          const SizedBox(width: 8),
          Text(
            depthKey.tr(),
            style: textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurface,
              fontFamily: 'Courier',
              fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  nameKey.tr(),
                  textAlign: TextAlign.right,
                  style: textTheme.labelSmall?.copyWith(
                    color: isActive
                        ? colorScheme.primaryContainer
                        : colorScheme.outline,
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                  ),
                ),
                if (captionKey != null)
                  Text(
                    captionKey!.tr(),
                    textAlign: TextAlign.right,
                    style: textTheme.labelSmall?.copyWith(
                      color: colorScheme.outline,
                      fontSize: 10,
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
