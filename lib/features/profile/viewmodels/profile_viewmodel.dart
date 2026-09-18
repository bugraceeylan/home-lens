import 'package:home_lens/core/constants/app_constants.dart';
import 'package:home_lens/core/error/map_error_to_message.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:mobx/mobx.dart';

part 'profile_viewmodel.g.dart';

class ProfileViewModel = _ProfileViewModel with _$ProfileViewModel;

abstract class _ProfileViewModel with Store {
  final String avatarAsset = AppConstants.onboardingAdvisorAsset;
  final String username = '@fdf';
  final String email = 'hamieyice2882@gmail.com';
  final String planBadgeKey = LocaleKeys.profilePlanFree;
  final int creditsRemaining = 3;
  final int analyzedCount = 12;
  final int savedCount = 6;
  final int pdfCount = 3;

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @observable
  String displayName = 'Fatih A.';

  @computed
  bool get hasError => errorMessage != null;

  @action
  Future<void> initialize() async {
    isLoading = true;
    errorMessage = null;

    try {
      displayName = 'Fatih A.';
    } on Object catch (error) {
      errorMessage = mapErrorToMessage(error);
    } finally {
      isLoading = false;
    }
  }

  @action
  void changeAvatar() {}

  @action
  void openSettings() {}

  @action
  void buyCredits() {}

  @action
  void openPromo() {}

  @action
  void openGuide() {}

  @action
  void openSupport() {}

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
