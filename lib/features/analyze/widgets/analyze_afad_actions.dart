import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/theme/app_glass.dart';
import 'package:home_lens/core/widgets/custom_container.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

class AnalyzeAfadActions extends StatelessWidget {
  const AnalyzeAfadActions({
    required this.onDownload,
    required this.onApprove,
    super.key,
  });

  final VoidCallback onDownload;
  final VoidCallback onApprove;

  static const double _barHeight = 48;
  static const double _bottomPadding = 12;

  static double reservedHeight(BuildContext context) {
    return _barHeight + _bottomPadding + MediaQuery.paddingOf(context).bottom;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GlassButton(
          icon: const Icon(Icons.download_for_offline),
          label: LocaleKeys.analyzeAfadDownload.tr(),
          width: 48,
          height: 48,
          iconSize: 20,
          iconColor: Theme.of(context).colorScheme.onSurface,
          stretch: AppGlass.buttonStretch,
          quality: GlassQuality.premium,
          useOwnLayer: true,
          settings: AppGlass.settings,
          shape: const LiquidRoundedSuperellipse(borderRadius: 16),
          onTap: onDownload,
        ),
        const SizedBox(width: 8),
        Expanded(child: _ApproveButton(onTap: onApprove)),
      ],
    );
  }
}

class _ApproveButton extends StatelessWidget {
  const _ApproveButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: 0.057,
      color: colorScheme.primaryContainer,
      borderRadius: 12,
      onTap: onTap,
      alignment: Alignment.center,
      customBoxShadow: [
        BoxShadow(
          color: colorScheme.primaryContainer.withValues(alpha: 0.35),
          blurRadius: 24,
        ),
      ],
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.verified, size: 20, color: colorScheme.onPrimaryContainer),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              LocaleKeys.analyzeAfadApprove.tr(),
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
