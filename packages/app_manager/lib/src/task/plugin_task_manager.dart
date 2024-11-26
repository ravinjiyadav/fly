import 'plugin_task.dart';

class PluginTaskManager {
  PluginTaskManager._();

  static final PluginTaskManager _pluginStore = PluginTaskManager._();
  static final List<PluginTask> _plugins = [];

  static PluginTaskManager addPlugins(List<PluginTask> plugins) {
    _plugins.addAll(plugins);

    return _pluginStore;
  }

  Future<void> invokeAll() async {
    return Future.forEach(_plugins, (element) async {
      await element.invoke();
    });
  }
}
