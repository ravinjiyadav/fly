import 'package:equatable/equatable.dart';
import 'package:taskit/src/data/constants/emoticon.dart';
import 'package:taskit/src/data/models/task/entry.dart';

import '../../constants/entry_status.dart';
import '../member/member.dart';
import '../tag/tag.dart';
import 'task_follow_up.dart';

class Task extends TEntry with EquatableMixin {
  final TaskFollowUp followUp;
  final Tag? tag;
  final int followUpCount;

  const Task({
    this.tag,
    this.followUp = const TaskFollowUp(),
    this.followUpCount = 0,
    required super.id,
    required super.title,
    super.description = '',
    required super.createdDate,
    required super.dueDate,
    super.closedOn,
    super.emoticon,
    super.haveUnreadEvent = false,
    super.status = EntryStatus.open,
    super.members = const [],
  });

  Task copyWith({
    TaskFollowUp? followUp,
    Tag? tag,
    int? followUpCount,
    int? id,
    String? title,
    String? description,
    Emoticon? emoticon,
    DateTime? createdDate,
    DateTime? dueDate,
    List<Member>? members,
    EntryStatus? status,
    bool? haveUnreadEvent,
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
      members: members ?? this.members,
      status: status ?? this.status,
      haveUnreadEvent: haveUnreadEvent ?? this.haveUnreadEvent,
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

//1. Task Emoticons
//
// 2. Task Age Calculation in 'days'
// - 'current date and time' minus 'date and time of creation'. This is only for Open tasks.
//
// 3. Performance Benchmark: While onboarding any employee, set monthly benchmarks on three metrics for each employee
//
// - # of open tasks less than X
// - % of Poorly Closed tasks less than Y%
// - Avg age of open tasks less than Z days
