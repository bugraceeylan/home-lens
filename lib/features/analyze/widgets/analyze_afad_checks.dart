import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';
import 'package:home_lens/features/analyze/widgets/analyze_report_section.dart';

class AnalyzeAfadChecks extends StatefulWidget {
  const AnalyzeAfadChecks({super.key});

  @override
  State<AnalyzeAfadChecks> createState() => _AnalyzeAfadChecksState();
}

class _AnalyzeAfadChecksState extends State<AnalyzeAfadChecks> {
  static const List<(String, String)> _items = [
    (LocaleKeys.analyzeAfadCheck1Title, LocaleKeys.analyzeAfadCheck1Caption),
    (LocaleKeys.analyzeAfadCheck2Title, LocaleKeys.analyzeAfadCheck2Caption),
    (LocaleKeys.analyzeAfadCheck3Title, LocaleKeys.analyzeAfadCheck3Caption),
    (LocaleKeys.analyzeAfadCheck4Title, LocaleKeys.analyzeAfadCheck4Caption),
  ];

  int? _copiedIndex;

  Future<void> _copy(int index) async {
    final item = _items[index];
    await Clipboard.setData(
      ClipboardData(text: '${item.$1.tr()} — ${item.$2.tr()}'),
    );
    if (!mounted) {
      return;
    }
    setState(() => _copiedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AnalyzeReportSection(
      icon: Icons.fact_check,
      titleKey: LocaleKeys.analyzeAfadChecksTitle,
      trailing: Text(
        LocaleKeys.analyzeAfadChecksBadge.tr().toUpperCase(),
        style: textTheme.labelSmall?.copyWith(
          color: colorScheme.primaryContainer,
          fontFamily: 'Courier',
          fontWeight: FontWeight.w700,
        ),
      ),
      child: Column(
        children: [
          for (var i = 0; i < _items.length; i++) ...[
            if (i > 0) const SizedBox(height: 8),
            _CheckRow(
              titleKey: _items[i].$1,
              captionKey: _items[i].$2,
              copied: _copiedIndex == i,
              onCopy: () => _copy(i),
            ),
          ],
        ],
      ),
    );
  }
}

class _CheckRow extends StatelessWidget {
  const _CheckRow({
    required this.titleKey,
    required this.captionKey,
    required this.copied,
    required this.onCopy,
  });

  final String titleKey;
  final String captionKey;
  final bool copied;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLowest,
      borderRadius: 8,
      padding: const EdgeInsets.all(12),
      onTap: onCopy,
      child: Row(
        children: [
          Icon(
            Icons.check_circle,
            size: 20,
            color: colorScheme.primaryContainer,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titleKey.tr(),
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  captionKey.tr(),
                  style: textTheme.labelSmall?.copyWith(
                    color: colorScheme.outline,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            copied ? Icons.done : Icons.content_copy,
            size: 18,
            color: copied
                ? colorScheme.primaryContainer
                : colorScheme.onSurfaceVariant,
            semanticLabel: LocaleKeys.analyzeAfadCopy.tr(),
          ),
        ],
      ),
    );
  }
}
