import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class AppSettings extends Equatable {
  const AppSettings({
    required this.locale,
    this.themeMode = ThemeMode.system,
  });

  final ThemeMode themeMode;
  final Locale locale;

  AppSettings copyWith({
    ThemeMode? themeMode,
    Locale? locale,
  }) {
    return AppSettings(
      themeMode: themeMode ?? this.themeMode,
      locale: locale ?? this.locale,
    );
  }

  @override
  String toString() {
    return 'AppSetting : ThemeMode = $themeMode, Locale $locale';
  }

  @override
  List<Object?> get props => [themeMode, locale];
}
