import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/constants/app_constants.dart';
import 'package:home_lens/core/extensions/app_radius_ext.dart';
import 'package:home_lens/core/extensions/size_config_ext.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';

class SplashLogo extends StatelessWidget {
  const SplashLogo({super.key});

  @override
  Widget build(BuildContext context) {
    final size = 0.28.w();

    return ClipRRect(
      borderRadius: 28.radius,
      child: Image.asset(
        AppConstants.logoAsset,
        width: size,
        height: size,
        fit: BoxFit.cover,
        semanticLabel: LocaleKeys.appName.tr(),
      ),
    );
  }
}
