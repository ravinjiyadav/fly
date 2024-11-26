import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/data/models/member/member.dart';
import 'package:taskit/src/data/models/notice/notice.dart';
import 'package:taskit/src/data/models/tag/tag.dart';
import 'package:taskit/src/data/source/local/box_name.dart';
import 'package:taskit/src/data/source/local/boxes/table_box.dart';

import '../data/models/task/task.dart';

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
