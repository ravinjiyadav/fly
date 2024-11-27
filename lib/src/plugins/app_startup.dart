import 'package:app_manager/app_manager.dart';
import 'package:flutter/foundation.dart';

import 'crash_reporter_task.dart';
import 'hive_plugin_task.dart';
import 'secure_storage_plugin_task.dart';

class AppStartup {
  AppStartup._();

  static PluginTaskManager pluginTaskManager({
    List<PluginTask> tasks = const [],
    AsyncCallback? openBoxes,
  }) {
    return PluginTaskManager.addPlugins([
      BasicStartupTask(),
      SecureStoragePluginTask(),
      HivePluginTask(openBoxes: openBoxes),
      CrashReporterTask(),
      ...tasks,
    ]);
  }
}
