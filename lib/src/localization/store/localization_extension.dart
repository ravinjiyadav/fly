import 'package:flutter/cupertino.dart';

import '../delegates/app_string_localizations.dart';

final RegExp _replaceArgRegex = RegExp('{}');

extension LocalizationExtension on String {
  String tr({List<String>? args, Map<String, dynamic>? namedArgs}) {
    String result = AppStringLocalizations.instance.getString(this);
    if (args != null) {
      for (var element in args) {
        result = result.replaceFirst(_replaceArgRegex, element);
      }
    }

    if (namedArgs != null) {
      namedArgs.forEach((String key, dynamic value) =>
          result = result.replaceAll(RegExp('{$key}'), value));
    }

    return result;
  }
}

extension MapExtension<K, V> on Map<K, V> {
  K? getKeyByValue(V value) {
    for (var element in entries) {
      if (element.value == value) {
        return element.key;
      }
    }

    return null;
  }
}

extension LocalizationContextX on BuildContext{
  String getString(String key) {
    return AppStringLocalizations.of(this).getString(key);
  }
}