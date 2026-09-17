import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/app_glass_header.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class AnalyzeReportActions extends StatelessWidget {
  const AnalyzeReportActions({
    required this.onAfadDetail,
    required this.onDownload,
    required this.onNewAnalysis,
    super.key,
  });

  final VoidCallback onAfadDetail;
  final VoidCallback onDownload;
  final VoidCallback onNewAnalysis;

  static const double _fabHeight = 48;
  static const double _newAnalysisHeight = 48;
  static const double _gap = 8;
  static const double _bottomPadding = 12;

  static double reservedHeight(BuildContext context) {
    return _fabHeight +
        _gap +
        _newAnalysisHeight +
        _bottomPadding +
        MediaQuery.paddingOf(context).bottom;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(
              child: AppGlassActionButton(
                label: LocaleKeys.analyzeReportAfadCta.tr(),
                icon: Icons.shield,
                onTap: onAfadDetail,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: AppGlassActionButton(
                label: LocaleKeys.analyzeReportDownload.tr(),
                icon: Icons.ios_share,
                onTap: onDownload,
              ),
            ),
          ],
        ),
        const SizedBox(height: _gap),
        _NewAnalysisButton(onTap: onNewAnalysis),
      ],
    );
  }
}

class _NewAnalysisButton extends StatelessWidget {
  const _NewAnalysisButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: 0.057,
      color: colorScheme.surfaceContainerHigh,
      borderRadius: 12,
      onTap: onTap,
      alignment: Alignment.center,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search, size: 18, color: colorScheme.onSurface),
          const SizedBox(width: 8),
          Text(
            LocaleKeys.analyzeReportNewAnalysis.tr(),
            style: textTheme.titleMedium?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
