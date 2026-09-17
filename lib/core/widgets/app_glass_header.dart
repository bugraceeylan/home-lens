import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/extensions/app_padding_ext.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/theme/app_glass.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

class AppGlassHeader extends StatelessWidget implements PreferredSizeWidget {
  const AppGlassHeader({
    required this.titleKey,
    this.subtitleKey,
    this.onBack,
    this.actions = const [],
    this.centerTitle = true,
    super.key,
  });

  final String titleKey;
  final String? subtitleKey;
  final VoidCallback? onBack;
  final List<Widget> actions;
  final bool centerTitle;

  double get _toolbarHeight => subtitleKey == null
      ? AppGlass.toolbarHeight
      : AppGlass.subtitleToolbarHeight;

  @override
  Size get preferredSize => Size.fromHeight(_toolbarHeight);

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final back = onBack;
    final subtitle = subtitleKey;

    return GlassAppBar(
      centerTitle: centerTitle,
      toolbarHeight: _toolbarHeight,
      buttonSettings: AppGlass.settings,
      leading: back == null
          ? null
          : GlassButton(
              icon: const Icon(Icons.arrow_back),
              label: LocaleKeys.analyzeReportBack.tr(),
              width: AppGlass.buttonSize,
              height: AppGlass.buttonSize,
              iconSize: 20,
              iconColor: colorScheme.onSurface,
              stretch: AppGlass.buttonStretch,
              quality: GlassQuality.premium,
              onTap: back,
            ),
      title: subtitle == null
          ? Text(
              titleKey.tr(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w600,
                fontSize: 17,
                height: 1,
                inherit: false,
                decoration: TextDecoration.none,
              ),
            )
          : _SubtitleTitle(titleKey: titleKey, subtitleKey: subtitle),
      actions: actions,
    );
  }
}

class _SubtitleTitle extends StatelessWidget {
  const _SubtitleTitle({required this.titleKey, required this.subtitleKey});

  final String titleKey;
  final String subtitleKey;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: const SizedBox(width: 6, height: 6),
            ),
            const SizedBox(width: 6),
            Text(
              subtitleKey.tr().toUpperCase(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: colorScheme.outline,
                fontWeight: FontWeight.w700,
                fontSize: 10,
                height: 1,
                letterSpacing: 0.8,
                inherit: false,
                decoration: TextDecoration.none,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          titleKey.tr(),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: colorScheme.onSurface,
            fontWeight: FontWeight.w600,
            fontSize: 17,
            height: 1,
            inherit: false,
            decoration: TextDecoration.none,
          ),
        ),
      ],
    );
  }
}

class AppGlassIconButton extends StatelessWidget {
  const AppGlassIconButton({
    required this.icon,
    required this.label,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GlassButton(
      icon: Icon(icon),
      label: label,
      width: AppGlass.buttonSize,
      height: AppGlass.buttonSize,
      iconSize: 20,
      iconColor: colorScheme.onSurface,
      stretch: AppGlass.buttonStretch,
      quality: GlassQuality.premium,
      onTap: onTap,
    );
  }
}

class AppGlassActionButton extends StatelessWidget {
  const AppGlassActionButton({
    required this.label,
    required this.icon,
    required this.onTap,
    super.key,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GlassButton.custom(
      height: 48,
      stretch: AppGlass.buttonStretch,
      quality: GlassQuality.premium,
      useOwnLayer: true,
      settings: AppGlass.settings,
      shape: const LiquidRoundedSuperellipse(borderRadius: 16),
      label: label,
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 18, color: colorScheme.primaryContainer),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w700,
                fontSize: 11,
                height: 1.2,
                inherit: false,
                decoration: TextDecoration.none,
              ),
            ),
          ),
        ],
      ).symmetric(h: 8),
    );
  }
}
