import 'package:taskit/src/data/models/task/entry_member.dart';

import '../../constants/emoticon.dart';
import '../../constants/entry_status.dart';

abstract class TEntry {
  final int id;
  final String title;
  final String description;
  final Emoticon emoticon;
  final DateTime createdDate;
  final DateTime dueDate;
  final DateTime? closedOn;
  final List<EntryMember> members;
  final EntryStatus status;
  final bool haveUnreadEvent;
  final String searchIndex;

  const TEntry({
    required this.id,
    required this.title,
    this.description = '',
    this.emoticon = Emoticon.neutral,
    required this.createdDate,
    required this.dueDate,
    this.closedOn,
    this.status = EntryStatus.open,
    this.members = const [],
    this.haveUnreadEvent = false,
    this.searchIndex = '',
  });
}
