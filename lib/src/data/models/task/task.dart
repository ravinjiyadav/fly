import 'package:equatable/equatable.dart';
import 'package:taskit/src/data/constants/emoticon.dart';
import 'package:taskit/src/data/models/task/entry.dart';
import 'package:taskit/src/data/models/task/entry_member.dart';

import '../../constants/entry_status.dart';
import '../member/member.dart';
import '../tag/tag.dart';
import 'follow_up_frequency.dart';

class Task extends TEntry with EquatableMixin {
  final FollowUpFrequency followUp;
  final Tag? tag;
  final int followUpCount;
  final DateTime? reOpenedOn;

  const Task({
    this.tag,
    this.followUp = const FollowUpFrequency(),
    this.followUpCount = 0,
    required super.id,
    required super.title,
    super.description = '',
    required super.createdDate,
    required super.dueDate,
    super.closedOn,
    this.reOpenedOn,
    super.emoticon,
    super.haveUnreadEvent = false,
    super.status = EntryStatus.open,
    super.members = const [],
    super.searchIndex,
  });

  Task copyWith({
    FollowUpFrequency? followUp,
    Tag? tag,
    int? followUpCount,
    int? id,
    String? title,
    String? description,
    Emoticon? emoticon,
    DateTime? createdDate,
    DateTime? dueDate,
    DateTime? closedOn,
    DateTime? reOpenedOn,
    List<EntryMember>? members,
    EntryStatus? status,
    bool? haveUnreadEvent,
    String? searchIndex,
  }) {
    return Task(
      followUp: followUp ?? this.followUp,
      tag: tag ?? this.tag,
      followUpCount: followUpCount ?? this.followUpCount,
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      emoticon: emoticon ?? this.emoticon,
      createdDate: createdDate ?? this.createdDate,
      dueDate: dueDate ?? this.dueDate,
      closedOn: closedOn ?? this.closedOn,
      reOpenedOn: reOpenedOn ?? this.reOpenedOn,
      members: members ?? this.members,
      status: status ?? this.status,
      haveUnreadEvent: haveUnreadEvent ?? this.haveUnreadEvent,
      searchIndex: searchIndex ?? this.searchIndex,
    );
  }

  @override
  List<Object?> get props => [
        followUp,
        tag,
        followUpCount,
        id,
        title,
        description,
        emoticon,
        createdDate,
        dueDate,
        members,
        status,
        haveUnreadEvent,
      ];
}
