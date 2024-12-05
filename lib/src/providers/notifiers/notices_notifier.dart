import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/data/models/task/notice.dart';
import 'package:taskit/src/data/source/mock/notice_mock.dart';
import 'package:taskit/src/providers/box_providers.dart';

final noticesProvider =
    NotifierProvider<NoticesNotifier, List<Notice>>(NoticesNotifier.new);

class NoticesNotifier extends Notifier<List<Notice>> {
  @override
  List<Notice> build() {
    final box = ref.read(noticeBoxProvider);

    final notices = NoticeMock.generateNotices(ref);

    return [
      ...box.all(),
      ...notices,
    ];
  }

  void addDraft(Notice notice) {
    // save to box
    addNotice(notice);
  }

  void addNotice(Notice notice) {
    final list = state.toList();
    final index = list.indexWhere((t) => t.id == notice.id);
    if (index != -1) {
      list.removeAt(index);
      list.insert(index, notice);
      state = list;
    } else {
      state = [notice, ...state];
    }
  }
}
