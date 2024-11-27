import 'package:flutter/material.dart';

import '../../local_store.dart';
import 'app_settings_box.dart';
import 'app_settings_box_key.dart';

class AppSettingsBoxImpl implements AppSettingsBox {
  const AppSettingsBoxImpl({required this.store});

  final LocalStore store;

  @override
  Locale appLocale() {
    final langCode = store.getString(
      AppSettingsBoxKey.appLocale.name,
      defaultValue: 'en',
    );

    return Locale.fromSubtags(languageCode: langCode ?? 'en');
  }

  @override
  Future<void> clear() {
    return store.clear();
  }

  @override
  Future<void> changeThemeMode(ThemeMode mode) {
    return store.putString(AppSettingsBoxKey.currentThemeMode.name, mode.name);
  }

  @override
  ThemeMode currentThemeMode() {
    final themeModeString = store.getString(
      AppSettingsBoxKey.currentThemeMode.name,
    );

    return switch (themeModeString) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }
}
