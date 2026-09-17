import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/di/injection.dart';
import 'package:home_lens/core/router/app_router.gr.dart';
import 'package:home_lens/features/main/viewmodels/main_viewmodel.dart';
import 'package:home_lens/features/main/widgets/main_bottom_nav.dart';
import 'package:home_lens/features/main/widgets/main_header.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

@RoutePage()
class MainView extends StatefulWidget {
  const MainView({super.key});

  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> {
  late final MainViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = getIt<MainViewModel>();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AutoTabsRouter(
      routes: const [
        HomeRoute(),
        AnalyzeRoute(),
        HistoryRoute(),
        ProfileRoute(),
      ],
      builder: (context, child) {
        final tabsRouter = AutoTabsRouter.of(context);
        return GlassScaffold(
          backgroundColor: colorScheme.surface,
          statusBarStyle: GlassStatusBarStyle.light,
          appBar: MainHeader(
            titleKey: _viewModel.titleKeyForIndex(tabsRouter.activeIndex),
            onNotifications: () {},
            onProfile: () => tabsRouter.setActiveIndex(3),
          ),
          bottomBar: MainBottomNav(
            currentIndex: tabsRouter.activeIndex,
            onSelect: tabsRouter.setActiveIndex,
          ),
          body: child,
        );
      },
    );
  }
}
