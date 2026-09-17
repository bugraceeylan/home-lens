import 'package:mobx/mobx.dart';

part 'analyze_afad_viewmodel.g.dart';

class AnalyzeAfadViewModel = _AnalyzeAfadViewModel with _$AnalyzeAfadViewModel;

abstract class _AnalyzeAfadViewModel with Store {
  final int safetyScore = 85;
  final double pgaMarker = 0.24;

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
  void shareReport() {}

  @action
  void downloadReport() {}

  @action
  void approveReport() {}
}
