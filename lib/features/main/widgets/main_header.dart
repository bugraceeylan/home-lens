import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/extensions/app_padding_ext.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

class MainHeader extends StatelessWidget implements PreferredSizeWidget {
  const MainHeader({
    required this.titleKey,
    required this.onNotifications,
    required this.onProfile,
    super.key,
  });

  final String titleKey;
  final VoidCallback onNotifications;
  final VoidCallback onProfile;

  static const double toolbarHeight = 44;

  static const _barGlass = LiquidGlassSettings(
    glassColor: Color.fromRGBO(255, 255, 255, 0.08),
    thickness: 30,
    blur: 3,
    refractiveIndex: 1.59,
    chromaticAberration: 0.3,
  );

  static double contentTopInset(BuildContext context) {
    return MediaQuery.paddingOf(context).top + toolbarHeight;
  }

  @override
  Size get preferredSize => const Size.fromHeight(toolbarHeight);

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GlassAppBar(
      centerTitle: false,
      buttonSettings: _barGlass,
      leading: GlassButton.custom(
        height: 40,
        shape: const LiquidRoundedSuperellipse(borderRadius: 20),
        stretch: 0.15,
        quality: GlassQuality.premium,
        label: titleKey.tr(),
        onTap: () {},
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.view_in_ar,
              size: 20,
              color: colorScheme.primaryContainer,
            ),
            const SizedBox(width: 6),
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
        ).symmetric(h: 12),
      ),
      actions: [
        GlassButton(
          icon: const Icon(Icons.notifications_outlined),
          label: LocaleKeys.homeNotifications.tr(),
          width: 40,
          height: 40,
          iconSize: 20,
          iconColor: colorScheme.onSurface,
          stretch: 0.15,
          quality: GlassQuality.premium,
          onTap: onNotifications,
        ),
        GlassButton(
          icon: const Icon(Icons.person),
          label: LocaleKeys.mainProfile.tr(),
          width: 40,
          height: 40,
          iconSize: 20,
          iconColor: colorScheme.onSurface,
          stretch: 0.15,
          quality: GlassQuality.premium,
          onTap: onProfile,
        ),
      ],
    );
  }
}
