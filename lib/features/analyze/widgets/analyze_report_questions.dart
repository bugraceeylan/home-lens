import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';
import 'package:home_lens/features/analyze/widgets/analyze_report_section.dart';

class AnalyzeReportQuestions extends StatefulWidget {
  const AnalyzeReportQuestions({required this.questionKeys, super.key});

  final List<String> questionKeys;

  @override
  State<AnalyzeReportQuestions> createState() => _AnalyzeReportQuestionsState();
}

class _AnalyzeReportQuestionsState extends State<AnalyzeReportQuestions> {
  int? _copiedIndex;
  bool _copiedAll = false;

  Future<void> _copyOne(int index) async {
    await Clipboard.setData(
      ClipboardData(text: widget.questionKeys[index].tr()),
    );
    if (!mounted) return;
    setState(() {
      _copiedIndex = index;
      _copiedAll = false;
    });
  }

  Future<void> _copyAll() async {
    final buffer = StringBuffer();
    for (var i = 0; i < widget.questionKeys.length; i++) {
      buffer.writeln('${i + 1}. ${widget.questionKeys[i].tr()}');
    }
    await Clipboard.setData(ClipboardData(text: buffer.toString().trim()));
    if (!mounted) return;
    setState(() {
      _copiedAll = true;
      _copiedIndex = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnalyzeReportSection(
      icon: Icons.checklist,
      iconColor: Theme.of(context).colorScheme.secondary,
      titleKey: LocaleKeys.analyzeReportQuestionsTitle,
      trailing: _CopyAllButton(copied: _copiedAll, onTap: _copyAll),
      child: Column(
        children: [
          for (var i = 0; i < widget.questionKeys.length; i++) ...[
            if (i > 0) const SizedBox(height: 8),
            _QuestionRow(
              index: i + 1,
              questionKey: widget.questionKeys[i],
              copied: _copiedIndex == i,
              onCopy: () => _copyOne(i),
            ),
          ],
        ],
      ),
    );
  }
}

class _CopyAllButton extends StatelessWidget {
  const _CopyAllButton({required this.copied, required this.onTap});

  final bool copied;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerHighest,
      borderRadius: 8,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      onTap: onTap,
      child: Row(
        children: [
          Icon(
            copied ? Icons.done : Icons.content_copy,
            size: 14,
            color: colorScheme.onSurface,
          ),
          const SizedBox(width: 4),
          Text(
            (copied
                    ? LocaleKeys.analyzeReportCopied
                    : LocaleKeys.analyzeReportCopyAll)
                .tr(),
            style: textTheme.labelSmall?.copyWith(color: colorScheme.onSurface),
          ),
        ],
      ),
    );
  }
}

class _QuestionRow extends StatelessWidget {
  const _QuestionRow({
    required this.index,
    required this.questionKey,
    required this.copied,
    required this.onCopy,
  });

  final int index;
  final String questionKey;
  final bool copied;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLow,
      borderRadius: 8,
      padding: const EdgeInsets.all(10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomContainer(
            width: 0.051,
            height: 0.024,
            color: colorScheme.surfaceContainerHighest,
            shape: BoxShape.circle,
            alignment: Alignment.center,
            child: Text(
              '$index',
              style: textTheme.labelSmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
                fontFamily: 'Courier',
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              questionKey.tr(),
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
          ),
          CustomContainer(
            width: null,
            height: null,
            color: Colors.transparent,
            onTap: onCopy,
            child: Icon(
              copied ? Icons.done : Icons.content_copy,
              size: 16,
              color: colorScheme.onSurfaceVariant,
              semanticLabel: LocaleKeys.analyzeReportCopyQuestion.tr(),
            ),
          ),
        ],
      ),
    );
  }
}
