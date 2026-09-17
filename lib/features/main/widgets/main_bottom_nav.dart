import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

class MainBottomNav extends StatelessWidget {
  const MainBottomNav({
    required this.currentIndex,
    required this.onSelect,
    super.key,
  });

  final int currentIndex;
  final ValueChanged<int> onSelect;

  static const double _barHeight = 64;
  static const double _verticalPadding = 20;
  static const double _extraClearance = 16;

  static double contentBottomInset(BuildContext context) {
    return _barHeight +
        _verticalPadding * 2 +
        _extraClearance +
        MediaQuery.paddingOf(context).bottom;
  }

  static const _barGlass = LiquidGlassSettings(
    glassColor: Color.fromRGBO(255, 255, 255, 0.08),
    thickness: 30,
    blur: 3,
    refractiveIndex: 1.59,
    chromaticAberration: 0.3,
  );

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GlassTabBar.bottom(
      selectedIndex: currentIndex,
      onTabSelected: onSelect,
      quality: GlassQuality.premium,
      settings: _barGlass,
      selectedIconColor: colorScheme.primaryContainer,
      selectedLabelColor: colorScheme.primaryContainer,
      unselectedIconColor: colorScheme.onSurfaceVariant,
      unselectedLabelColor: colorScheme.onSurfaceVariant,
      textStyle: const TextStyle(
        fontSize: 12,
        height: 1,
        letterSpacing: 0,
        inherit: false,
      ),
      tabs: [
        GlassTab(
          icon: const Icon(Icons.home_outlined),
          activeIcon: const Icon(Icons.home),
          label: LocaleKeys.mainHome.tr(),
        ),
        GlassTab(
          icon: const Icon(Icons.document_scanner_outlined),
          activeIcon: const Icon(Icons.document_scanner),
          label: LocaleKeys.mainAnalyze.tr(),
        ),
        GlassTab(
          icon: const Icon(Icons.folder_open_outlined),
          activeIcon: const Icon(Icons.folder_open),
          label: LocaleKeys.mainHistory.tr(),
        ),
        GlassTab(
          icon: const Icon(Icons.account_circle_outlined),
          activeIcon: const Icon(Icons.account_circle),
          label: LocaleKeys.mainProfile.tr(),
        ),
      ],
    );
  }
}
