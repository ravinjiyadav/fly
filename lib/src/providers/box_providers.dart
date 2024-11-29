import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/data/models/app_settings/app_settings.dart';
import 'package:taskit/src/data/models/member/member.dart';
import 'package:taskit/src/data/models/tag/tag.dart';
import 'package:taskit/src/data/models/task/notice.dart';
import 'package:taskit/src/data/source/local/box_name.dart';
import 'package:taskit/src/data/source/local/boxes/settings/app_settings_box.dart';
import 'package:taskit/src/data/source/local/boxes/settings/app_settings_box_impl.dart';
import 'package:taskit/src/data/source/local/boxes/table_box.dart';
import 'package:taskit/src/data/source/local/boxes/token/token_box.dart';
import 'package:taskit/src/data/source/local/boxes/token/token_box_impl.dart';

import '../data/models/task/task.dart';

final tokenBoxProvider = StateProvider<TokenBox>((_) {
  return TokenBoxImpl.init(
    store: BoxName.token.hiveStore(),
  );
});

final appSettingBoxProvider = StateProvider.autoDispose<AppSettingsBox>((_) {
  return AppSettingsBoxImpl(
    store: BoxName.appSettings.hiveStore<AppSettings>(),
  );
});

final taskBoxProvider = StateProvider<TableBox<Task>>((ref) {
  return TableBox<Task>(BoxName.task.hiveStore<Task>());
});

final noticeBoxProvider = StateProvider<TableBox<Notice>>((ref) {
  return TableBox<Notice>(BoxName.notice.hiveStore<Notice>());
});

final memberBoxProvider = StateProvider<TableBox<Member>>((ref) {
  return TableBox<Member>(BoxName.member.hiveStore<Member>());
});

final tagBoxProvider = StateProvider<TableBox<Tag>>((ref) {
  return TableBox<Tag>(BoxName.tag.hiveStore<Tag>());
});
