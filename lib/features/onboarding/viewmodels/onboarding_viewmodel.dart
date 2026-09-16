import 'package:home_lens/core/error/map_error_to_message.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/features/onboarding/viewmodels/onboarding_page_data.dart';
import 'package:mobx/mobx.dart';

part 'onboarding_viewmodel.g.dart';

class OnboardingViewModel = _OnboardingViewModel with _$OnboardingViewModel;

abstract class _OnboardingViewModel with Store {
  final List<OnboardingPageData> pages = const [
    OnboardingPageData(
      kind: OnboardingPageKind.welcome,
      titleKey: LocaleKeys.onboardingWelcomeTitle,
      subtitleKey: LocaleKeys.onboardingWelcomeSubtitle,
    ),
    OnboardingPageData(
      kind: OnboardingPageKind.analysisTips,
      titleKey: LocaleKeys.onboardingTipsTitle,
      subtitleKey: LocaleKeys.onboardingTipsSubtitle,
    ),
    OnboardingPageData(
      kind: OnboardingPageKind.reportContents,
      titleKey: LocaleKeys.onboardingReportContentsHeading,
      subtitleKey: LocaleKeys.onboardingReportContentsSubtitle,
    ),
    OnboardingPageData(
      kind: OnboardingPageKind.capture,
      titleKey: LocaleKeys.onboardingCaptureTitle,
      subtitleKey: LocaleKeys.onboardingCaptureSubtitle,
    ),
    OnboardingPageData(
      kind: OnboardingPageKind.report,
      titleKey: LocaleKeys.onboardingReportTitle,
      subtitleKey: LocaleKeys.onboardingReportSubtitle,
    ),
    OnboardingPageData(
      kind: OnboardingPageKind.alerts,
      titleKey: LocaleKeys.onboardingAlertsTitle,
      subtitleKey: LocaleKeys.onboardingAlertsSubtitle,
    ),
  ];

  @observable
  int currentIndex = 0;

  @observable
  String? errorMessage;

  @computed
  bool get isLastPage => currentIndex == pages.length - 1;

  @computed
  bool get hasError => errorMessage != null;

  /// Marks onboarding as done. Persist this flag once local storage exists.
  @action
  Future<bool> complete() async {
    errorMessage = null;

    try {
      return true;
    } on Object catch (error) {
      errorMessage = mapErrorToMessage(error);
      return false;
    }
  }
}
