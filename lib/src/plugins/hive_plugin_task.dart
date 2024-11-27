import 'dart:convert';

import 'package:app_manager/app_manager.dart';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:taskit/src/data/models/app_settings/app_settings.dart';
import 'package:taskit/src/data/models/member/member.dart';
import 'package:taskit/src/data/models/notice/notice.dart';
import 'package:taskit/src/data/models/tag/tag.dart';
import 'package:taskit/src/data/models/task/task.dart';
import 'package:taskit/src/data/source/local/box_name.dart';
import 'package:taskit/src/logger/dc_logger.dart';

import 'secure_storage_plugin_task.dart';

class HivePluginTask extends PluginTask {
  final AsyncCallback? openBoxes;

  HivePluginTask({this.openBoxes});

  @override
  Future invoke() async {
    await Hive.initFlutter();

    // Retrieving key from secure storage
    var containsEncryptionKey = await secureStorageManager.containsKey(
      key: 'local_store_encryption_key',
    );
    if (!containsEncryptionKey) {
      logD("No Encryption key found");
      var key = Hive.generateSecureKey();
      logD("No Encryption key Generated $key");
      await secureStorageManager.write(
        key: 'local_store_encryption_key',
        value: base64UrlEncode(key),
      );
    }

    final key =
        await secureStorageManager.read(key: 'local_store_encryption_key');

    // decode retrieved key
    // var encryptionKey = base64Url.decode(key!);
    logD("No Encryption key Decoded = $key");
    // Hive.registerAdapter(JournalAdapter());

    await BoxName.appSettings.openBox();
    await BoxName.task.openBox<Task>();
    await BoxName.notice.openBox<Notice>();
    await BoxName.tag.openBox<Tag>();
    await BoxName.member.openBox<Member>();

    // open all boxes here
    await openBoxes?.call();
  }
}
