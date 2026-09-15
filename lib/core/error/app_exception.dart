import 'package:home_lens/core/l10n/locale_keys.dart';

sealed class AppException implements Exception {
  const AppException(this.message);

  /// Localization key. Translate in the UI with `.tr()`.
  final String message;

  @override
  String toString() => message;
}

final class UnknownAppException extends AppException {
  const UnknownAppException([super.message = LocaleKeys.errorUnknown]);
}

final class NetworkAppException extends AppException {
  const NetworkAppException([super.message = LocaleKeys.errorNetwork]);
}
