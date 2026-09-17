import 'package:home_lens/core/constants/app_constants.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:mobx/mobx.dart';

part 'analyze_report_viewmodel.g.dart';

class AnalyzeReportViewModel = _AnalyzeReportViewModel
    with _$AnalyzeReportViewModel;

abstract class _AnalyzeReportViewModel with Store {
  final String heroAsset = AppConstants.homeAnalysisModaAsset;
  final double listingMarker = 0.48;
  final double legalRisk = 0.10;
  final double afadRisk = 0.22;
  final double priceRisk = 0.45;
  final int conditionScore = 78;
  final int mobilityScore = 92;

  final List<String> questionKeys = const [
    LocaleKeys.analyzeReportQ1,
    LocaleKeys.analyzeReportQ2,
    LocaleKeys.analyzeReportQ3,
  ];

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
}
