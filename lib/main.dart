import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';
import 'package:home_lens/app.dart';
import 'package:home_lens/core/di/injection.dart';
import 'package:home_lens/core/l10n/app_locales.dart';
import 'package:intl/date_symbol_data_local.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await initializeDateFormatting(AppLocales.tr.languageCode);
  await initializeDateFormatting(AppLocales.en.languageCode);
  await configureDependencies();
  runApp(
    EasyLocalization(
      supportedLocales: AppLocales.supported,
      path: AppLocales.path,
      fallbackLocale: AppLocales.fallback,
      startLocale: AppLocales.fallback,
      useOnlyLangCode: true,
      child: HomeLensApp(),
    ),
  );
}
