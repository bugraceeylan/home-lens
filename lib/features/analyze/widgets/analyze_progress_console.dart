import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class AnalyzeProgressConsole extends StatelessWidget {
  const AnalyzeProgressConsole({super.key});

  static const List<(String, String?, String, _LogTone)> _logs = [
    (
      LocaleKeys.analyzeProgressLog1Label,
      LocaleKeys.analyzeProgressLog1Detail,
      LocaleKeys.analyzeProgressLog1Status,
      _LogTone.ok,
    ),
    (
      LocaleKeys.analyzeProgressLog2Label,
      LocaleKeys.analyzeProgressLog2Detail,
      LocaleKeys.analyzeProgressLog2Status,
      _LogTone.low,
    ),
    (
      LocaleKeys.analyzeProgressLog3Label,
      null,
      LocaleKeys.analyzeProgressLog3Status,
      _LogTone.computing,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLowest,
      borderRadius: 16,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const _ConsoleHeader(),
          const SizedBox(height: 8),
          _LogLine(log: _logs[0]),
          const SizedBox(height: 4),
          _LogLine(log: _logs[1]),
          const SizedBox(height: 4),
          _LogLine(log: _logs[2]),
        ],
      ),
    );
  }
}

enum _LogTone { ok, low, computing }

class _ConsoleHeader extends StatelessWidget {
  const _ConsoleHeader();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        CustomContainer(
          width: 0.02,
          height: 0.009,
          color: colorScheme.primaryContainer,
          shape: BoxShape.circle,
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            LocaleKeys.analyzeProgressConsoleTitle.tr().toUpperCase(),
            overflow: TextOverflow.ellipsis,
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
              fontSize: 10,
              letterSpacing: 0.6,
            ),
          ),
        ),
        Text(
          LocaleKeys.analyzeProgressConsoleThread.tr(),
          style: textTheme.labelSmall?.copyWith(
            color: colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
            fontSize: 10,
            fontFamily: 'Courier',
          ),
        ),
      ],
    );
  }
}

class _LogLine extends StatelessWidget {
  const _LogLine({required this.log});

  final (String, String?, String, _LogTone) log;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final statusColor = switch (log.$4) {
      _LogTone.ok => colorScheme.primaryContainer,
      _LogTone.low => colorScheme.surfaceTint,
      _LogTone.computing => colorScheme.secondary,
    };

    return Row(
      children: [
        Text(
          '> ',
          style: textTheme.labelSmall?.copyWith(
            color: colorScheme.primaryContainer,
            fontWeight: FontWeight.w600,
            fontFamily: 'Courier',
            fontSize: 11,
          ),
        ),
        Expanded(
          child: Text(
            [log.$1.tr(), if (log.$2 != null) log.$2!.tr()].join('  '),
            overflow: TextOverflow.ellipsis,
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurface,
              fontFamily: 'Courier',
              fontSize: 11,
            ),
          ),
        ),
        Text(
          log.$3.tr(),
          style: textTheme.labelSmall?.copyWith(
            color: statusColor,
            fontWeight: FontWeight.w600,
            fontFamily: 'Courier',
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}
