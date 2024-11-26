import 'dart:async';

import 'package:sentry_flutter/sentry_flutter.dart';

class CrashReportingInitializer {
  CrashReportingInitializer._();

  static Future<void> init({
    required FutureOr<void> Function() app,
    required String reportingUrl,
  }) {
    return SentryFlutter.init(
      (options) {
        options.dsn = reportingUrl;
        options.tracesSampleRate = 1.0;
        options.profilesSampleRate = 1.0;
      },
      appRunner: app,
    );
  }
}
