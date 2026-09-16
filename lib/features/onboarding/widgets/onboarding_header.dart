import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/extensions/app_padding_ext.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

class OnboardingHeader extends StatelessWidget implements PreferredSizeWidget {
  const OnboardingHeader({required this.onSkip, super.key});

  final VoidCallback onSkip;

  static const double toolbarHeight = 56;

  @override
  Size get preferredSize => const Size.fromHeight(toolbarHeight);

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      bottom: false,
      child: SizedBox(
        height: toolbarHeight,
        child: Row(
          children: [
            CustomContainer(
              width: 0.092,
              height: 0.042,
              color: colorScheme.surfaceContainerHigh,
              borderRadius: 12,
              alignment: Alignment.center,
              enableBoxShadow: true,
              shadowColor: Colors.black.withValues(alpha: 0.04),
              child: Icon(
                Icons.view_in_ar,
                size: 20,
                color: colorScheme.primaryContainer,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                LocaleKeys.appBrand.tr(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            GlassButton.custom(
              onTap: onSkip,
              useOwnLayer: true,
              width: 80,
              height: 40,
              stretch: 0.15,
              shape: const LiquidRoundedSuperellipse(borderRadius: 20),
              child: Text(
                LocaleKeys.onboardingSkip.tr(),
                style: textTheme.labelLarge?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ).symmetric(h: 20),
      ),
    );
  }
}
