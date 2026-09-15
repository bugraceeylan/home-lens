import 'package:home_lens/core/error/map_error_to_message.dart';
import 'package:mobx/mobx.dart';

part 'profile_viewmodel.g.dart';

class ProfileViewModel = _ProfileViewModel with _$ProfileViewModel;

abstract class _ProfileViewModel with Store {
  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @observable
  String displayName = '';

  @computed
  bool get hasError => errorMessage != null;

  @action
  Future<void> initialize() async {
    isLoading = true;
    errorMessage = null;

    try {
      displayName = '';
    } on Object catch (error) {
      errorMessage = mapErrorToMessage(error);
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<bool> logout() async {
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
