import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:home_lens/core/di/injection.dart';
import 'package:home_lens/features/analyze/viewmodels/analyze_viewmodel.dart';
import 'package:home_lens/features/analyze/widgets/analyze_advisor_card.dart';
import 'package:home_lens/features/analyze/widgets/analyze_cta_button.dart';
import 'package:home_lens/features/analyze/widgets/analyze_hero.dart';
import 'package:home_lens/features/analyze/widgets/analyze_input_header.dart';
import 'package:home_lens/features/analyze/widgets/analyze_map_card.dart';
import 'package:home_lens/features/analyze/widgets/analyze_mode_tabs.dart';
import 'package:home_lens/features/analyze/widgets/analyze_recommended.dart';
import 'package:home_lens/features/analyze/widgets/analyze_telemetry.dart';
import 'package:home_lens/features/analyze/widgets/analyze_upload_cards.dart';
import 'package:home_lens/features/main/widgets/main_bottom_nav.dart';
import 'package:home_lens/features/main/widgets/main_header.dart';

@RoutePage()
class AnalyzeView extends StatefulWidget {
  const AnalyzeView({super.key});

  @override
  State<AnalyzeView> createState() => _AnalyzeViewState();
}

class _AnalyzeViewState extends State<AnalyzeView> {
  late final AnalyzeViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = getIt<AnalyzeViewModel>();
    unawaited(_viewModel.initialize());
  }

  @override
  Widget build(BuildContext context) {
    return Observer(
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
            MainHeader.contentTopInset(context) + 8,
            20,
            MainBottomNav.contentBottomInset(context),
          ),
          children: [
            const AnalyzeHero(),
            const SizedBox(height: 12),
            const AnalyzeModeTabs(),
            const SizedBox(height: 24),
            const AnalyzeInputHeader(),
            const SizedBox(height: 8),
            AnalyzeUploadCards(
              photoCount: _viewModel.photoCount,
              maxPhotos: _viewModel.maxPhotos,
              onAddText: _viewModel.addListingText,
              onPickPhotos: _viewModel.pickPhotos,
            ),
            const SizedBox(height: 8),
            AnalyzeMapCard(
              locationKey: _viewModel.locationKey,
              onUpload: _viewModel.uploadMapScreenshot,
              onSelectLocation: _viewModel.selectLocation,
            ),
            const SizedBox(height: 8),
            const AnalyzeRecommended(),
            const SizedBox(height: 24),
            AnalyzeCtaButton(onAnalyze: _viewModel.analyze),
            const SizedBox(height: 24),
            const AnalyzeAdvisorCard(),
            const SizedBox(height: 8),
            const AnalyzeTelemetry(),
          ],
        );
      },
    );
  }
}
