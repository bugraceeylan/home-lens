import 'package:home_lens/core/constants/app_constants.dart';
import 'package:home_lens/core/error/map_error_to_message.dart';
import 'package:home_lens/features/splash/viewmodels/splash_destination.dart';
import 'package:mobx/mobx.dart';

part 'splash_viewmodel.g.dart';

class SplashViewModel = _SplashViewModel with _$SplashViewModel;

abstract class _SplashViewModel with Store {
  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @observable
  bool isAuthenticated = false;

  @observable
  bool hasCompletedOnboarding = false;

  @observable
  SplashDestination? destination;

  @computed
  bool get hasError => errorMessage != null;

  @action
  Future<void> initialize() async {
    isLoading = true;
    errorMessage = null;
    destination = null;

    try {
      await Future.wait<void>([
        userInit(),
        Future<void>.delayed(AppConstants.splashMinDuration),
      ]);
    } on Object catch (error) {
      errorMessage = mapErrorToMessage(error);
      isLoading = false;
    }
  }

  /// Session bootstrap. Replace the stub with a GetCurrentUser UseCase
  /// once auth infrastructure exists.
  @action
  Future<void> userInit() async {
    isAuthenticated = false;
    hasCompletedOnboarding = false;
    if (isAuthenticated) {
      destination = SplashDestination.main;
      return;
    }
    destination = hasCompletedOnboarding
        ? SplashDestination.auth
        : SplashDestination.onboarding;
  }
}
