import 'package:home_lens/core/error/map_error_to_message.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:mobx/mobx.dart';

part 'auth_viewmodel.g.dart';

class AuthViewModel = _AuthViewModel with _$AuthViewModel;

abstract class _AuthViewModel with Store {
  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @computed
  bool get hasError => errorMessage != null;

  @action
  Future<bool> login({required String email, required String password}) async {
    isLoading = true;
    errorMessage = null;

    try {
      if (email.trim().isEmpty || password.isEmpty) {
        errorMessage = LocaleKeys.authEmailPasswordRequired;
        return false;
      }
      return true;
    } on Object catch (error) {
      errorMessage = mapErrorToMessage(error);
      return false;
    } finally {
      isLoading = false;
    }
  }
}
