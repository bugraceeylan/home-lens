import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:home_lens/core/di/injection.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/router/app_router.gr.dart';
import 'package:home_lens/core/theme/app_glass.dart';
import 'package:home_lens/core/widgets/app_glass_header.dart';
import 'package:home_lens/features/analyze/viewmodels/analyze_report_viewmodel.dart';
import 'package:home_lens/features/analyze/widgets/analyze_report_actions.dart';
import 'package:home_lens/features/analyze/widgets/analyze_report_hero.dart';
import 'package:home_lens/features/analyze/widgets/analyze_report_market.dart';
import 'package:home_lens/features/analyze/widgets/analyze_report_poi.dart';
import 'package:home_lens/features/analyze/widgets/analyze_report_property.dart';
import 'package:home_lens/features/analyze/widgets/analyze_report_pros_cons.dart';
import 'package:home_lens/features/analyze/widgets/analyze_report_questions.dart';
import 'package:home_lens/features/analyze/widgets/analyze_report_risk.dart';
import 'package:home_lens/features/analyze/widgets/analyze_report_synthesis.dart';
import 'package:home_lens/features/analyze/widgets/analyze_report_visual.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

@RoutePage()
class AnalyzeReportView extends StatefulWidget {
  const AnalyzeReportView({super.key});

  @override
  State<AnalyzeReportView> createState() => _AnalyzeReportViewState();
}

class _AnalyzeReportViewState extends State<AnalyzeReportView> {
  late final AnalyzeReportViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = getIt<AnalyzeReportViewModel>();
    unawaited(_viewModel.initialize());
  }

  Future<void> _onBack() async {
    await context.router.maybePop();
  }

  Future<void> _onNewAnalysis() async {
    await context.router.maybePop();
  }

  Future<void> _onAfadDetail() async {
    await context.router.push(const AnalyzeAfadRoute());
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GlassScaffold(
      backgroundColor: colorScheme.surface,
      statusBarStyle: GlassStatusBarStyle.light,
      settings: AppGlass.settings,
      appBar: AppGlassHeader(
        titleKey: LocaleKeys.analyzeReportTitle,
        onBack: _onBack,
        actions: [
          AppGlassIconButton(
            icon: Icons.ios_share,
            label: LocaleKeys.analyzeReportShare.tr(),
            onTap: _viewModel.shareReport,
          ),
          AppGlassIconButton(
            icon: Icons.person,
            label: LocaleKeys.mainProfile.tr(),
            onTap: () {},
          ),
        ],
      ),
      bodyOverlays: [
        Positioned(
          left: 16,
          right: 16,
          bottom: 0,
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: GlassIsolationScope(
                defaultQuality: GlassQuality.premium,
                child: AnalyzeReportActions(
                  onAfadDetail: _onAfadDetail,
                  onDownload: _viewModel.downloadReport,
                  onNewAnalysis: _onNewAnalysis,
                ),
              ),
            ),
          ),
        ),
      ],
      body: Observer(
        builder: (_) {
          if (_viewModel.hasError) {
            return Center(child: Text(_viewModel.errorMessage?.tr() ?? ''));
          }
          return ListView(
            physics: const AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics(),
            ),
            padding: EdgeInsets.fromLTRB(
              20,
              AppGlass.contentTopInset(context) + 8,
              20,
              AnalyzeReportActions.reservedHeight(context),
            ),
            children: [
              AnalyzeReportHero(heroAsset: _viewModel.heroAsset),
              const SizedBox(height: 16),
              AnalyzeReportMarket(listingMarker: _viewModel.listingMarker),
              const SizedBox(height: 16),
              AnalyzeReportRisk(
                legalRisk: _viewModel.legalRisk,
                afadRisk: _viewModel.afadRisk,
                priceRisk: _viewModel.priceRisk,
              ),
              const SizedBox(height: 16),
              const AnalyzeReportProsCons(),
              const SizedBox(height: 16),
              AnalyzeReportVisual(conditionScore: _viewModel.conditionScore),
              const SizedBox(height: 16),
              const AnalyzeReportSynthesis(),
              const SizedBox(height: 16),
              const AnalyzeReportProperty(),
              const SizedBox(height: 16),
              AnalyzeReportPoi(mobilityScore: _viewModel.mobilityScore),
              const SizedBox(height: 16),
              AnalyzeReportQuestions(questionKeys: _viewModel.questionKeys),
            ],
          );
        },
      ),
    );
  }
}
