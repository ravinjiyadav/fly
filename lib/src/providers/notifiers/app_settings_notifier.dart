import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/data/models/app_settings/app_settings.dart';
import 'package:taskit/src/localization/store/string_store.dart';

import '../box_providers.dart';

class AppSettingsNotifier extends AutoDisposeNotifier<AppSettings> {
  void changeThemeMode(ThemeMode mode) {
    ref.read(appSettingBoxProvider).changeThemeMode(mode);
    state = state.copyWith(themeMode: mode);
  }

  void changeLocale(Locale locale) {
    state = state.copyWith(locale: locale);
  }

  Map<String, String> languages = {};

  Future<void> loadLanguages() async {
    // final String jsonString =
    //     await rootBundle.loadString('assets/jsons/language.json');
    for (var k in StringStore.strings.keys) {
      languages[k] = k;
    }
    // final Map<String, dynamic> jsonMap = json.decode(jsonString);
    // languages = jsonMap.map((key, value) => MapEntry(key, value as String));
  }

  @override
  AppSettings build() {
    loadLanguages();
    final box = ref.read(appSettingBoxProvider);

    return AppSettings(
      locale: box.appLocale(),
      themeMode: box.currentThemeMode(),
    );
  }
}

final appSettingsProvider =
    AutoDisposeNotifierProvider<AppSettingsNotifier, AppSettings>(
        AppSettingsNotifier.new);
