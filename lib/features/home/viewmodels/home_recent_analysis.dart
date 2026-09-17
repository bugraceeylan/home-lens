import 'package:home_lens/core/constants/app_constants.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';

enum HomeAnalysisTone { safe, warning }

enum HomeAnalysisStatusKind { verified, warning, shield }

class HomeRecentAnalysis {
  const HomeRecentAnalysis({
    required this.titleKey,
    required this.priceKey,
    required this.statusKey,
    required this.timeKey,
    required this.imageAsset,
    required this.statusKind,
    required this.tone,
  });

  final String titleKey;
  final String priceKey;
  final String statusKey;
  final String timeKey;
  final String imageAsset;
  final HomeAnalysisStatusKind statusKind;
  final HomeAnalysisTone tone;

  static const List<HomeRecentAnalysis> samples = [
    HomeRecentAnalysis(
      titleKey: LocaleKeys.homeAnalysisModaTitle,
      priceKey: LocaleKeys.homeAnalysisModaPrice,
      statusKey: LocaleKeys.homeAnalysisModaStatus,
      timeKey: LocaleKeys.homeAnalysisModaTime,
      imageAsset: AppConstants.homeAnalysisModaAsset,
      statusKind: HomeAnalysisStatusKind.verified,
      tone: HomeAnalysisTone.safe,
    ),
    HomeRecentAnalysis(
      titleKey: LocaleKeys.homeAnalysisBesiktasTitle,
      priceKey: LocaleKeys.homeAnalysisBesiktasPrice,
      statusKey: LocaleKeys.homeAnalysisBesiktasStatus,
      timeKey: LocaleKeys.homeAnalysisBesiktasTime,
      imageAsset: AppConstants.homeAnalysisBesiktasAsset,
      statusKind: HomeAnalysisStatusKind.warning,
      tone: HomeAnalysisTone.warning,
    ),
    HomeRecentAnalysis(
      titleKey: LocaleKeys.homeAnalysisAcibademTitle,
      priceKey: LocaleKeys.homeAnalysisAcibademPrice,
      statusKey: LocaleKeys.homeAnalysisAcibademStatus,
      timeKey: LocaleKeys.homeAnalysisAcibademTime,
      imageAsset: AppConstants.homeAnalysisAcibademAsset,
      statusKind: HomeAnalysisStatusKind.shield,
      tone: HomeAnalysisTone.safe,
    ),
  ];
}
