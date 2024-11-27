import '../store/string_store.dart';
import 'package:flutter/material.dart';

import 'app_string_localizations.dart';

class AppStringLocalizationsDelegate
    extends LocalizationsDelegate<AppStringLocalizations> {
  const AppStringLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      StringStore.strings.keys.toList().contains(locale.languageCode);

  @override
  Future<AppStringLocalizations> load(Locale locale) {
    // Returning a SynchronousFuture here because an async "load" operation
    // isn't needed to produce an instance of DemoLocalizations.
    // return SynchronousFuture<AppStringLocalizations>(AppStringLocalizations(locale));
    return AppStringLocalizations.load(locale);
  }

  @override
  bool shouldReload(AppStringLocalizationsDelegate old) => false;
}
