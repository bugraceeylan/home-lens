import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/di/injection.dart';
import 'package:home_lens/core/router/app_router.gr.dart';
import 'package:home_lens/features/main/viewmodels/main_viewmodel.dart';
import 'package:home_lens/features/main/widgets/main_bottom_nav.dart';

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
    return AutoTabsScaffold(
      routes: const [HomeRoute(), ProfileRoute()],
      appBarBuilder: (context, tabsRouter) {
        return AppBar(
          title: Text(_viewModel.titleKeyForIndex(tabsRouter.activeIndex).tr()),
        );
      },
      bottomNavigationBuilder: (context, tabsRouter) {
        return MainBottomNav(
          currentIndex: tabsRouter.activeIndex,
          onSelect: tabsRouter.setActiveIndex,
        );
      },
    );
  }
}
