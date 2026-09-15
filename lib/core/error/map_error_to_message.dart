import 'package:home_lens/core/error/app_exception.dart';

String mapErrorToMessage(Object error) {
  if (error is AppException) {
    return error.message;
  }
  return const UnknownAppException().message;
}
