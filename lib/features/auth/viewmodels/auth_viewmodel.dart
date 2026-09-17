import 'package:home_lens/core/error/map_error_to_message.dart';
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

  /// Stub for Google, Apple, and guest until Firebase Auth exists.
  @action
  Future<bool> continueWithoutPassword() async {
    isLoading = true;
    errorMessage = null;

    try {
      return true;
    } on Object catch (error) {
      errorMessage = mapErrorToMessage(error);
      return false;
    } finally {
      isLoading = false;
    }
  }
}
