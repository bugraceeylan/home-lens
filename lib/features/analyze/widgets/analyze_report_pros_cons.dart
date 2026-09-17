import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';
import 'package:home_lens/features/analyze/widgets/analyze_report_section.dart';

class AnalyzeReportProsCons extends StatelessWidget {
  const AnalyzeReportProsCons({super.key});

  static const List<(String, String)> _proItems = [
    (LocaleKeys.analyzeReportPro1Title, LocaleKeys.analyzeReportPro1Body),
    (LocaleKeys.analyzeReportPro2Title, LocaleKeys.analyzeReportPro2Body),
    (LocaleKeys.analyzeReportPro3Title, LocaleKeys.analyzeReportPro3Body),
  ];

  static const List<(String, String)> _conItems = [
    (LocaleKeys.analyzeReportCon1Title, LocaleKeys.analyzeReportCon1Body),
    (LocaleKeys.analyzeReportCon2Title, LocaleKeys.analyzeReportCon2Body),
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AnalyzeReportSection(
      icon: Icons.balance,
      iconColor: colorScheme.secondary,
      titleKey: LocaleKeys.analyzeReportProsTitle,
      trailing: CustomContainer(
        width: null,
        height: null,
        color: colorScheme.surfaceContainerHighest,
        borderRadius: 999,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        child: Text(
          LocaleKeys.analyzeReportProsBadge.tr(),
          style: textTheme.labelSmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      child: const Column(
        children: [
          _BulletGroup(
            headerKey: LocaleKeys.analyzeReportProsHeader,
            headerColorIsError: false,
            items: _proItems,
          ),
          SizedBox(height: 8),
          _BulletGroup(
            headerKey: LocaleKeys.analyzeReportConsHeader,
            headerColorIsError: true,
            items: _conItems,
          ),
        ],
      ),
    );
  }
}

class _BulletGroup extends StatelessWidget {
  const _BulletGroup({
    required this.headerKey,
    required this.headerColorIsError,
    required this.items,
  });

  final String headerKey;
  final bool headerColorIsError;
  final List<(String, String)> items;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final accent = headerColorIsError
        ? colorScheme.error
        : colorScheme.primaryContainer;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLow,
      borderRadius: 12,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                headerColorIsError ? Icons.warning_amber : Icons.add_circle,
                size: 16,
                color: accent,
              ),
              const SizedBox(width: 6),
              Text(
                headerKey.tr().toUpperCase(),
                style: textTheme.labelSmall?.copyWith(
                  color: accent,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.6,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const SizedBox(height: 8),
            _Bullet(titleKey: items[i].$1, bodyKey: items[i].$2, color: accent),
          ],
        ],
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  const _Bullet({
    required this.titleKey,
    required this.bodyKey,
    required this.color,
  });

  final String titleKey;
  final String bodyKey;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomContainer(
          width: 0.015,
          height: 0.007,
          color: color,
          shape: BoxShape.circle,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: titleKey.tr(),
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextSpan(
                  text: bodyKey.tr(),
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
