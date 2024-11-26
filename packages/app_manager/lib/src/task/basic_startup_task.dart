import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'plugin_task.dart';

class BasicStartupTask extends PluginTask {
  @override
  Future<void> invoke() async {
    LicenseRegistry.addLicense(() async* {
      final license = await rootBundle.loadString('google_fonts/OFL.txt');
      yield LicenseEntryWithLineBreaks(['google_fonts'], license);
    });

    WidgetsFlutterBinding.ensureInitialized();
  }
}
