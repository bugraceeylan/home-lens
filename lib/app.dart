import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/di/injection.dart';
import 'package:home_lens/core/extensions/device_config.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/router/app_router.dart';
import 'package:home_lens/core/theme/app_theme.dart';

class HomeLensApp extends StatelessWidget {
  HomeLensApp({super.key}) : _router = getIt<AppRouter>();

  final AppRouter _router;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: LocaleKeys.appName.tr(),
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.dark,
      locale: context.locale,
      supportedLocales: context.supportedLocales,
      localizationsDelegates: context.localizationDelegates,
      routerConfig: _router.config(),
      builder: (context, child) {
        DeviceConfig().init(context);
        return Material(
          type: MaterialType.transparency,
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
