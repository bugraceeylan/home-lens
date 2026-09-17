import 'package:auto_route/auto_route.dart';
import 'package:home_lens/core/router/app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'View,Route')
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => const RouteType.adaptive();

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: SplashRoute.page, path: '/', initial: true),
    AutoRoute(page: OnboardingRoute.page, path: '/onboarding'),
    AutoRoute(page: AuthRoute.page, path: '/auth'),
    AutoRoute(page: RegisterRoute.page, path: '/register'),
    AutoRoute(
      page: MainRoute.page,
      path: '/main',
      children: [
        AutoRoute(page: HomeRoute.page, path: 'home', initial: true),
        AutoRoute(page: AnalyzeRoute.page, path: 'analyze'),
        AutoRoute(page: HistoryRoute.page, path: 'history'),
        AutoRoute(page: ProfileRoute.page, path: 'profile'),
      ],
    ),
    AutoRoute(page: AnalyzeReportRoute.page, path: '/analyze-report'),
    AutoRoute(page: AnalyzeAfadRoute.page, path: '/analyze-afad'),
  ];
}
