import 'package:home_lens/core/error/map_error_to_message.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:mobx/mobx.dart';

part 'home_viewmodel.g.dart';

class HomeViewModel = _HomeViewModel with _$HomeViewModel;

abstract class _HomeViewModel with Store {
  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @observable
  String subtitleKey = LocaleKeys.homeSubtitle;

  @computed
  bool get hasError => errorMessage != null;

  @action
  Future<void> initialize() async {
    isLoading = true;
    errorMessage = null;

    try {
      subtitleKey = LocaleKeys.homeSubtitle;
    } on Object catch (error) {
      errorMessage = mapErrorToMessage(error);
    } finally {
      isLoading = false;
    }
  }
}
