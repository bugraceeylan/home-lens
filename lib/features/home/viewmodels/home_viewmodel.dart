import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/features/home/viewmodels/home_recent_analysis.dart';
import 'package:mobx/mobx.dart';

part 'home_viewmodel.g.dart';

class HomeViewModel = _HomeViewModel with _$HomeViewModel;

abstract class _HomeViewModel with Store {
  final String userNameKey = LocaleKeys.homeUserName;
  final String planBadgeKey = LocaleKeys.homePlanFree;
  final int creditsRemaining = 1;
  final bool hasUnreadNotifications = true;
  final List<HomeRecentAnalysis> recentAnalyses = HomeRecentAnalysis.samples;

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @computed
  bool get hasError => errorMessage != null;

  @action
  Future<void> initialize() async {
    isLoading = false;
    errorMessage = null;
  }
}
