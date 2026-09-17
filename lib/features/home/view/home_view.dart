import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:home_lens/core/di/injection.dart';
import 'package:home_lens/features/home/viewmodels/home_viewmodel.dart';
import 'package:home_lens/features/home/widgets/home_analysis_guide.dart';
import 'package:home_lens/features/home/widgets/home_greeting.dart';
import 'package:home_lens/features/home/widgets/home_quick_actions.dart';
import 'package:home_lens/features/home/widgets/home_recent_analyses.dart';
import 'package:home_lens/features/home/widgets/home_seismic_status.dart';
import 'package:home_lens/features/main/widgets/main_bottom_nav.dart';
import 'package:home_lens/features/main/widgets/main_header.dart';

@RoutePage()
class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  late final HomeViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = getIt<HomeViewModel>();
    unawaited(_viewModel.initialize());
  }

  void _openTab(int index) {
    AutoTabsRouter.of(context).setActiveIndex(index);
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
            HomeGreeting(
              userNameKey: _viewModel.userNameKey,
              creditsRemaining: _viewModel.creditsRemaining,
              planBadgeKey: _viewModel.planBadgeKey,
              hasUnreadNotifications: _viewModel.hasUnreadNotifications,
              onNotifications: () {},
            ),
            const SizedBox(height: 24),
            HomeQuickActions(
              onNewAnalysis: () => _openTab(1),
              onAfadQuery: () => _openTab(1),
            ),
            const SizedBox(height: 24),
            const HomeAnalysisGuide(),
            const SizedBox(height: 24),
            HomeRecentAnalyses(
              items: _viewModel.recentAnalyses,
              onSeeAll: () => _openTab(2),
            ),
            const SizedBox(height: 16),
            const HomeSeismicStatus(),
          ],
        );
      },
    );
  }
}
