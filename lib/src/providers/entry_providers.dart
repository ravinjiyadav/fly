import 'package:collection/collection.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/data/constants/entry_group.dart';
import 'package:taskit/src/data/constants/member_role.dart';
import 'package:taskit/src/data/models/member/member.dart';

import '../data/models/task/task.dart';
import 'notifiers/tasks_notifier.dart';

final groupingProvider = StateProvider<EntryGroup>((ref) {
  return EntryGroup.none;
});

final groupedTasksProvider =
    StateProvider.autoDispose<Map<dynamic, List<Task>>>((ref) {
  final tasks = ref.watch(tasksProvider);
  final groupBySelector = ref.watch(groupingProvider);

  return switch (groupBySelector) {
    EntryGroup.emoticons => groupBy(tasks, (Task task) => task.emoticon),
    EntryGroup.tag => groupBy(tasks, (Task task) => task.tag),
    EntryGroup.assignee => _groupByAssignee(tasks),
    _ => {EntryGroup.none: tasks}
  };
});

Map<Member, List<Task>> _groupByAssignee(List<Task> tasks) {
  Map<Member, List<Task>> groupedByMember = {};

  for (var task in tasks) {
    for (var member in task.members) {
      if (member.role == MemberRole.assignee) {
        groupedByMember.putIfAbsent(member, () => []).add(task);
      }
    }
  }

  return groupedByMember;
}
