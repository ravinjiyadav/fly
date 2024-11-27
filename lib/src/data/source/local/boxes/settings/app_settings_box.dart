import 'package:flutter/material.dart' show Locale, ThemeMode;

abstract class AppSettingsBox {
  ThemeMode currentThemeMode();

  Future<void> changeThemeMode(ThemeMode mode);

  Locale appLocale();

  Future<void> clear();
}
