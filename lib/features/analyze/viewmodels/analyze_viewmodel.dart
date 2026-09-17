import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:mobx/mobx.dart';

part 'analyze_viewmodel.g.dart';

class AnalyzeViewModel = _AnalyzeViewModel with _$AnalyzeViewModel;

abstract class _AnalyzeViewModel with Store {
  final String locationKey = LocaleKeys.analyzeLocationModa;
  final int maxPhotos = 6;

  @observable
  int photoCount = 0;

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

  @action
  void addListingText() {}

  @action
  void pickPhotos() {
    if (photoCount >= maxPhotos) {
      return;
    }
    photoCount++;
  }

  @action
  void uploadMapScreenshot() {}

  @action
  void selectLocation() {}

  @action
  void analyze() {}
}
