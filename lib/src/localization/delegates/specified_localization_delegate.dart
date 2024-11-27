import 'package:flutter/material.dart';

import 'app_string_localizations.dart';
import 'app_string_localizations_delegate.dart';

class SpecifiedLocalizationDelegate
    extends LocalizationsDelegate<AppStringLocalizations> {
  final Locale overriddenLocale;

  const SpecifiedLocalizationDelegate(this.overriddenLocale);

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<AppStringLocalizations> load(Locale locale) =>
      const AppStringLocalizationsDelegate().load(overriddenLocale);

  @override
  bool shouldReload(SpecifiedLocalizationDelegate old) => true;
}
