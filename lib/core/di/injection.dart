import 'package:get_it/get_it.dart';
import 'package:home_lens/core/router/app_router.dart';
import 'package:home_lens/features/analyze/viewmodels/analyze_afad_viewmodel.dart';
import 'package:home_lens/features/analyze/viewmodels/analyze_report_viewmodel.dart';
import 'package:home_lens/features/analyze/viewmodels/analyze_viewmodel.dart';
import 'package:home_lens/features/auth/viewmodels/auth_viewmodel.dart';
import 'package:home_lens/features/home/viewmodels/home_viewmodel.dart';
import 'package:home_lens/features/main/viewmodels/main_viewmodel.dart';
import 'package:home_lens/features/onboarding/viewmodels/onboarding_viewmodel.dart';
import 'package:home_lens/features/profile/viewmodels/profile_viewmodel.dart';
import 'package:home_lens/features/splash/viewmodels/splash_viewmodel.dart';

final GetIt getIt = GetIt.instance;

Future<void> configureDependencies() async {
  getIt
    ..registerLazySingleton<AppRouter>(AppRouter.new)
    ..registerFactory<SplashViewModel>(SplashViewModel.new)
    ..registerFactory<OnboardingViewModel>(OnboardingViewModel.new)
    ..registerFactory<AuthViewModel>(AuthViewModel.new)
    ..registerFactory<MainViewModel>(MainViewModel.new)
    ..registerFactory<HomeViewModel>(HomeViewModel.new)
    ..registerFactory<AnalyzeViewModel>(AnalyzeViewModel.new)
    ..registerFactory<AnalyzeReportViewModel>(AnalyzeReportViewModel.new)
    ..registerFactory<AnalyzeAfadViewModel>(AnalyzeAfadViewModel.new)
    ..registerFactory<ProfileViewModel>(ProfileViewModel.new);
}
