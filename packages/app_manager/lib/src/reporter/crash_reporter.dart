import 'package:flutter/material.dart' show NavigatorObserver;

typedef CrashErrorLogger = Future<void> Function({
  Object? object,
  StackTrace? stackTrace,
});

abstract class CrashReporter {
  NavigatorObserver? observer();

  CrashErrorLogger logger();
}
