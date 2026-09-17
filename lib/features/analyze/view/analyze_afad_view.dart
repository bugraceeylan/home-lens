import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:home_lens/core/di/injection.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/theme/app_glass.dart';
import 'package:home_lens/core/widgets/app_glass_header.dart';
import 'package:home_lens/features/analyze/viewmodels/analyze_afad_viewmodel.dart';
import 'package:home_lens/features/analyze/widgets/analyze_afad_actions.dart';
import 'package:home_lens/features/analyze/widgets/analyze_afad_checks.dart';
import 'package:home_lens/features/analyze/widgets/analyze_afad_code.dart';
import 'package:home_lens/features/analyze/widgets/analyze_afad_safety.dart';
import 'package:home_lens/features/analyze/widgets/analyze_afad_seismic.dart';
import 'package:home_lens/features/analyze/widgets/analyze_afad_signature.dart';
import 'package:home_lens/features/analyze/widgets/analyze_afad_soil.dart';
import 'package:home_lens/features/analyze/widgets/analyze_afad_status.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

@RoutePage()
class AnalyzeAfadView extends StatefulWidget {
  const AnalyzeAfadView({super.key});

  @override
  State<AnalyzeAfadView> createState() => _AnalyzeAfadViewState();
}

class _AnalyzeAfadViewState extends State<AnalyzeAfadView> {
  late final AnalyzeAfadViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = getIt<AnalyzeAfadViewModel>();
    unawaited(_viewModel.initialize());
  }

  Future<void> _onBack() async {
    await context.router.maybePop();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GlassScaffold(
      backgroundColor: colorScheme.surface,
      statusBarStyle: GlassStatusBarStyle.light,
      settings: AppGlass.settings,
      appBar: AppGlassHeader(
        titleKey: LocaleKeys.analyzeAfadTitle,
        subtitleKey: LocaleKeys.analyzeAfadEyebrow,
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
                child: AnalyzeAfadActions(
                  onDownload: _viewModel.downloadReport,
                  onApprove: _viewModel.approveReport,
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
              AppGlass.contentTopInset(context, hasSubtitle: true) + 8,
              20,
              AnalyzeAfadActions.reservedHeight(context),
            ),
            children: [
              const AnalyzeAfadStatus(),
              const SizedBox(height: 16),
              AnalyzeAfadSafety(score: _viewModel.safetyScore),
              const SizedBox(height: 16),
              AnalyzeAfadSeismic(pgaMarker: _viewModel.pgaMarker),
              const SizedBox(height: 16),
              const AnalyzeAfadSoil(),
              const SizedBox(height: 16),
              const AnalyzeAfadCode(),
              const SizedBox(height: 16),
              const AnalyzeAfadChecks(),
              const SizedBox(height: 16),
              const AnalyzeAfadSignature(),
            ],
          );
        },
      ),
    );
  }
}
