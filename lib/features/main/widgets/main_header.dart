import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/extensions/app_padding_ext.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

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

  static const double toolbarHeight = 56;

  static double contentTopInset(BuildContext context) {
    return MediaQuery.paddingOf(context).top + toolbarHeight;
  }

  @override
  Size get preferredSize => const Size.fromHeight(toolbarHeight);

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return ColoredBox(
      color: colorScheme.surface,
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: toolbarHeight,
          child: Row(
            children: [
              CustomContainer(
                width: 0.082,
                height: 0.038,
                color: colorScheme.surfaceContainerHigh,
                borderRadius: 8,
                alignment: Alignment.center,
                child: Icon(
                  Icons.view_in_ar,
                  size: 20,
                  color: colorScheme.primaryContainer,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  titleKey.tr(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleLarge?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              CustomContainer(
                width: 0.112,
                height: 0.051,
                color: Colors.transparent,
                onTap: onNotifications,
                alignment: Alignment.center,
                child: Icon(
                  Icons.notifications_outlined,
                  size: 22,
                  color: colorScheme.onSurfaceVariant,
                  semanticLabel: LocaleKeys.homeNotifications.tr(),
                ),
              ),
              CustomContainer(
                width: 0.082,
                height: 0.038,
                color: colorScheme.primary,
                shape: BoxShape.circle,
                onTap: onProfile,
                alignment: Alignment.center,
                child: Icon(
                  Icons.person,
                  size: 18,
                  color: colorScheme.onPrimary,
                  semanticLabel: LocaleKeys.mainProfile.tr(),
                ),
              ),
            ],
          ).symmetric(h: 20),
        ),
      ),
    );
  }
}
