import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/data/constants/emoticon.dart';
import 'package:taskit/src/data/models/member/member.dart';
import 'package:taskit/src/data/models/task/notice.dart';
import 'package:taskit/src/providers/box_providers.dart';

final noticesProvider =
    NotifierProvider<NoticesNotifier, List<Notice>>(NoticesNotifier.new);

class NoticesNotifier extends Notifier<List<Notice>> {
  @override
  List<Notice> build() {
    final box = ref.read(noticeBoxProvider);

    return [
      ...box.all(),
      Notice(
        id: 1,
        title: "Project Deadline",
        description: "Complete all tasks before the deadline.",
        createdDate: DateTime.parse("2024-11-25T10:00:00Z"),
        dueDate: DateTime.parse("2024-11-30T17:00:00Z"),
        emoticon: Emoticon.neutral,
        members: [
          Member(id: 101, name: "Alice"),
          Member(id: 102, name: "Bob"),
        ],
        consentRequired: true,
        mandatoryAcceptance: false,
        haveUnreadEvent: true,
      ),
      Notice(
        id: 2,
        title: "Team Meeting",
        description: "Monthly meeting to discuss progress and roadblocks.",
        createdDate: DateTime.parse("2024-11-20T15:00:00Z"),
        dueDate: DateTime.now().add(Duration(hours: 4)),
        emoticon: Emoticon.happy,
        members: [
          Member(id: 103, name: "Charlie"),
          Member(id: 104, name: "Diana"),
        ],
        consentRequired: true,
        mandatoryAcceptance: true,
      ),
      Notice(
        id: 3,
        title: "System Maintenance",
        description: "Scheduled downtime for server maintenance.",
        createdDate: DateTime.parse("2024-11-22T08:00:00Z"),
        dueDate: DateTime.now().add(Duration(hours: 6)),
        emoticon: Emoticon.dislike,
        members: [
          Member(id: 105, name: "Eve"),
        ],
        consentRequired: true,
        mandatoryAcceptance: false,
      ),
      Notice(
        id: 4,
        title: "Feedback Session",
        description: "Provide feedback on the new features.",
        createdDate: DateTime.parse("2024-11-18T09:00:00Z"),
        dueDate: DateTime.parse("2024-11-28T16:00:00Z"),
        emoticon: Emoticon.happy,
        members: [
          Member(id: 106, name: "Frank"),
          Member(id: 107, name: "Grace"),
        ],
        consentRequired: false,
        mandatoryAcceptance: false,
      ),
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
