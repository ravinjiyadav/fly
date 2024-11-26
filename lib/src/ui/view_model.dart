import 'package:flutter/foundation.dart';
import '../data/constants/screen_state.dart';
import '../logger/dc_logger.dart';

mixin class ViewModel {
  final ValueNotifier<ScreenState> _screenStateNotifier =
      ValueNotifier(ScreenState.content);

  ValueNotifier<ScreenState> get screenStateNotifier => _screenStateNotifier;

  ScreenState get uiState => _screenStateNotifier.value;

  set uiState(ScreenState state) => _screenStateNotifier.value = state;

  String get tag => "";

  void dispose() {
    logD("$tag dispose called");
  }
}
