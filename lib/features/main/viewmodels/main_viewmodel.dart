import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:mobx/mobx.dart';

part 'main_viewmodel.g.dart';

class MainViewModel = _MainViewModel with _$MainViewModel;

abstract class _MainViewModel with Store {
  static const List<String> tabTitleKeys = [
    LocaleKeys.mainHome,
    LocaleKeys.mainAnalyze,
    LocaleKeys.mainHistory,
    LocaleKeys.mainProfile,
  ];

  String titleKeyForIndex(int index) {
    if (index < 0 || index >= tabTitleKeys.length) {
      return tabTitleKeys.first;
    }
    return tabTitleKeys[index];
  }
}
