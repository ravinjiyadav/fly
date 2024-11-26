import 'package:flutter/material.dart' show NavigatorObserver, debugPrint;

import 'crash_reporter.dart';

final CrashReporterManager _crashReporterManager = CrashReporterManager._();

class CrashReporterManager {
  CrashReporterManager._();

  final List<CrashReporter> _reporters = [];

  void recruit(List<CrashReporter> reporters) {
    _reporters.addAll(reporters);
  }

  static CrashReporterManager get instance => _crashReporterManager;

  List<NavigatorObserver> observers() {
    List<NavigatorObserver> list = [];
    for (var reporter in _reporters) {
      final observer = reporter.observer();
      if (observer != null) {
        list.add(observer);
      }
    }
    return list;
  }

  Future<dynamic> scoop({
    Object? object,
    StackTrace? stackTrace,
  }) async {
    debugPrint("Crash Reporter scoop to ${_reporters.length} Reporters");
    for (int i = 0; i < _reporters.length; i++) {
      await _reporters[i].logger()(object: object, stackTrace: stackTrace);
    }
  }
}
