import 'package:app_manager/app_manager.dart';
import 'package:taskit/src/logger/dc_logger.dart';

class CrashReporterTask implements PluginTask {
  @override
  Future<void> invoke() async {
    CrashReporterManager.instance.recruit([SentryReporter()]);
    errorLogger = customReportError;
  }

  static void customReportError({Object? error, StackTrace? stackTrace}) {
    CrashReporterManager.instance.scoop(object: error, stackTrace: stackTrace);
  }
}
