import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stack_trace/stack_trace.dart' as stack_trace;
import 'package:taskit/src/taskit_app.dart';

import 'src/plugins/app_startup.dart';

void main() async {
  await AppStartup.pluginTaskManager().invokeAll();

  runApp(const ProviderScope(child: TaskitApp()));
  //TODO(Dinesh): Do not remove it, use it once sentry setup
  // await CrashReportingInitializer.init(
  //   app: () => runApp(const ProviderScope(child: FlyApp())),
  //   reportingUrl: appConfigService.crashReportingUrl(),
  // );

  FlutterError.demangleStackTrace = (StackTrace stack) {
    if (stack is stack_trace.Trace) return stack.vmTrace;
    if (stack is stack_trace.Chain) return stack.toTrace().vmTrace;
    return stack;
  };
}
