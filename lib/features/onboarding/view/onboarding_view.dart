import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:home_lens/core/di/injection.dart';
import 'package:home_lens/core/extensions/app_padding_ext.dart';
import 'package:home_lens/core/router/app_router.gr.dart';
import 'package:home_lens/features/onboarding/viewmodels/onboarding_page_data.dart';
import 'package:home_lens/features/onboarding/viewmodels/onboarding_viewmodel.dart';
import 'package:home_lens/features/onboarding/widgets/onboarding_analysis_tips_page.dart';
import 'package:home_lens/features/onboarding/widgets/onboarding_get_started_page.dart';
import 'package:home_lens/features/onboarding/widgets/onboarding_glass_bottom_bar.dart';
import 'package:home_lens/features/onboarding/widgets/onboarding_header.dart';
import 'package:home_lens/features/onboarding/widgets/onboarding_market_page.dart';
import 'package:home_lens/features/onboarding/widgets/onboarding_report_contents_page.dart';
import 'package:home_lens/features/onboarding/widgets/onboarding_welcome_page.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

@RoutePage()
class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  late final OnboardingViewModel _viewModel;
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _viewModel = getIt<OnboardingViewModel>();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finishTo(PageRouteInfo route) async {
    final didComplete = await _viewModel.complete();
    if (!didComplete || !mounted) return;
    await context.router.replaceAll([route]);
  }

  Future<void> _onNext() async {
    if (_viewModel.isLastPage) {
      await _finishTo(const RegisterRoute());
      return;
    }
    await _pageController.nextPage(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeInOut,
    );
  }

  Future<void> _onPageSelected(int index) {
    return _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return _OnboardingScaffold(
      viewModel: _viewModel,
      pageController: _pageController,
      onSkip: () => unawaited(_finishTo(const AuthRoute())),
      onNext: () => unawaited(_onNext()),
      onRegister: () => unawaited(_finishTo(const RegisterRoute())),
      onProvider: () => unawaited(_finishTo(const MainRoute())),
      onPageSelected: (index) => unawaited(_onPageSelected(index)),
    );
  }
}

class _OnboardingScaffold extends StatelessWidget {
  const _OnboardingScaffold({
    required this.viewModel,
    required this.pageController,
    required this.onSkip,
    required this.onNext,
    required this.onRegister,
    required this.onProvider,
    required this.onPageSelected,
  });

  final OnboardingViewModel viewModel;
  final PageController pageController;
  final VoidCallback onSkip;
  final VoidCallback onNext;
  final VoidCallback onRegister;
  final VoidCallback onProvider;
  final ValueChanged<int> onPageSelected;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GlassScaffold(
      backgroundColor: colorScheme.surface,
      statusBarStyle: GlassStatusBarStyle.light,
      extendBody: false,
      appBar: OnboardingHeader(onSkip: onSkip),
      bodyOverlays: [
        Align(
          alignment: Alignment.bottomCenter,
          child: Observer(
            builder: (_) => OnboardingGlassBottomBar(
              pageController: pageController,
              pageCount: viewModel.pages.length,
              currentIndex: viewModel.currentIndex,
              isLastPage: viewModel.isLastPage,
              onNext: onNext,
              onPageChanged: onPageSelected,
            ),
          ),
        ),
      ],
      body: PageView.builder(
        controller: pageController,
        itemCount: viewModel.pages.length,
        onPageChanged: (index) => viewModel.currentIndex = index,
        itemBuilder: (context, index) {
          final page = viewModel.pages[index];
          final child = switch (page.kind) {
            OnboardingPageKind.welcome => const OnboardingWelcomePage(),
            OnboardingPageKind.analysisTips =>
              const OnboardingAnalysisTipsPage(),
            OnboardingPageKind.reportContents =>
              const OnboardingReportContentsPage(),
            OnboardingPageKind.market => const OnboardingMarketPage(),
            OnboardingPageKind.getStarted => OnboardingGetStartedPage(
              onStart: onRegister,
              onGoogleSignIn: onProvider,
              onAppleSignIn: onProvider,
              onGuest: onProvider,
            ),
          };
          return child.symmetric(h: 20);
        },
      ),
    );
  }
}
