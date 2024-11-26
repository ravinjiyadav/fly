import 'package:flutter/material.dart' show NavigatorObserver;
import 'package:sentry_flutter/sentry_flutter.dart';

import 'crash_reporter.dart';

class SentryReporter extends CrashReporter {
  @override
  NavigatorObserver? observer() => SentryNavigatorObserver();

  @override
  CrashErrorLogger logger() => _logError;

  Future<void> _logError({Object? object, StackTrace? stackTrace}) async {
    await Sentry.captureException(object, stackTrace: stackTrace);
  }
}
