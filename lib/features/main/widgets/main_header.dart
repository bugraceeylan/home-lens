import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/extensions/app_padding_ext.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/theme/app_glass.dart';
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

  static const double toolbarHeight = AppGlass.toolbarHeight;

  static double contentTopInset(BuildContext context) {
    return AppGlass.contentTopInset(context);
  }

  @override
  Size get preferredSize => const Size.fromHeight(AppGlass.toolbarHeight);

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GlassAppBar(
      centerTitle: false,
      buttonSettings: AppGlass.settings,
      leading: GlassButton.custom(
        height: AppGlass.buttonSize,
        shape: AppGlass.buttonShape,
        stretch: AppGlass.buttonStretch,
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
          width: AppGlass.buttonSize,
          height: AppGlass.buttonSize,
          iconSize: 20,
          iconColor: colorScheme.onSurface,
          stretch: AppGlass.buttonStretch,
          quality: GlassQuality.premium,
          onTap: onNotifications,
        ),
        GlassButton(
          icon: const Icon(Icons.person),
          label: LocaleKeys.mainProfile.tr(),
          width: AppGlass.buttonSize,
          height: AppGlass.buttonSize,
          iconSize: 20,
          iconColor: colorScheme.onSurface,
          stretch: AppGlass.buttonStretch,
          quality: GlassQuality.premium,
          onTap: onProfile,
        ),
      ],
    );
  }
}
