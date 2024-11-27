import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../store/string_store.dart';

class AppStringLocalizations {
  Locale locale = const Locale.fromSubtags(languageCode: "en");

  AppStringLocalizations();

  static AppStringLocalizations? _instance;

  static AppStringLocalizations get instance =>
      _instance ?? (_instance = AppStringLocalizations());

  static Future<AppStringLocalizations> load(Locale locale) {
    instance.locale = locale;
    final String name = locale.countryCode?.isEmpty ?? true
        ? locale.languageCode
        : locale.toString();
    final String localeName = Intl.canonicalizedLocale(name);
    Intl.defaultLocale = localeName;
    // return SynchronousFuture<AppStringLocalizations>(AppStringLocalizations(locale));

    return SynchronousFuture<AppStringLocalizations>(instance);
  }

  static AppStringLocalizations of(BuildContext context) {
    return Localizations.of<AppStringLocalizations>(
      context,
      AppStringLocalizations,
    )!;
  }

  String getString(String resId) {
    return StringStore.strings[locale.languageCode]?[resId] ??
        StringStore.strings['en']?[resId] ??
        (StringStore.stringsFallback[locale.languageCode]?[resId] ??
            StringStore.stringsFallback['en']?[resId]) ??
        "$resId not found";
  }
}
