import 'package:collection/collection.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/data/constants/entry_group.dart';
import 'package:taskit/src/data/constants/entry_status.dart';
import 'package:taskit/src/data/constants/member_role.dart';
import 'package:taskit/src/data/constants/sort_by.dart';
import 'package:taskit/src/data/constants/sort_order.dart';
import 'package:taskit/src/data/models/member/member.dart';
import 'package:taskit/src/logger/dc_logger.dart';
import 'package:taskit/src/providers/notifiers/view_options_notifier.dart';

import '../data/models/task/task.dart';
import '../data/models/task/tasks_metric.dart';
import 'notifiers/tasks_notifier.dart';

final groupedTasksProvider =
    StateProvider.autoDispose<Map<dynamic, List<Task>>>((ref) {
  final tasks = ref.watch(tasksProvider.select(
    (s) => s.where((test) => test.status != EntryStatus.closed).toList(),
  ));

  final viewOptions = ref.watch(viewOptionsProvider);

  switch (viewOptions.sortBy) {
    case SortBy.taskAge:
      viewOptions.sortOrder == SortOrder.asc
          ? tasks.sortByCompare(
              (task) => task.createdDate, (a, b) => a.compareTo(b))
          : tasks.sortByCompare(
              (task) => task.createdDate, (a, b) => b.compareTo(a));
      break;
    case SortBy.dueDate:
      viewOptions.sortOrder == SortOrder.asc
          ? tasks.sortByCompare(
              (task) => task.dueDate, (a, b) => a.compareTo(b))
          : tasks.sortByCompare(
              (task) => task.dueDate, (a, b) => b.compareTo(a));
    case SortBy.followUpCount:
      viewOptions.sortOrder == SortOrder.asc
          ? tasks.sortByCompare(
              (task) => task.followUpCount, (a, b) => a.compareTo(b))
          : tasks.sortByCompare(
              (task) => task.followUpCount, (a, b) => b.compareTo(a));
      break;
  }

  return switch (viewOptions.groupBy) {
    EntryGroup.emoticons => groupBy(tasks, (Task task) => task.emoticon),
    EntryGroup.tag => groupBy(tasks, (Task task) => task.tag),
    EntryGroup.assignee => _groupByAssignee(tasks),
    _ => {EntryGroup.none: tasks}
  };
});

final closedTasksProviders = StateProvider.autoDispose<List<Task>>((ref) {
  final tasks = ref.watch(tasksProvider.select(
    (s) => s.where((test) => test.status == EntryStatus.closed).toList(),
  ));

  ref.onDispose(() {
    logD('Closed Tasks provider disposed');
  });

  return tasks;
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

final tasksMetricProvider = StateProvider.autoDispose<TasksMetric>((ref) {
  final tasks = ref.watch(tasksProvider);

  final openTasks = tasks.where((t) => t.status == EntryStatus.open);
  final closedTasks = tasks.where((t) => t.status == EntryStatus.closed);
  final poorlyClosedTasks = closedTasks.where(
      (task) => task.closedOn != null && task.closedOn!.isBefore(task.dueDate));
  int poorlyClosedTasksPercentage = 0;

  logD(
      'Closed Task ${closedTasks.length} poorly closed ${poorlyClosedTasks.length}');

  if (closedTasks.isNotEmpty) {
    poorlyClosedTasksPercentage =
        ((poorlyClosedTasks.length / closedTasks.length) * 100).toInt();
  }

  Duration openDuration = Duration.zero;
  final currentDate = DateTime.now();

  for (final task in openTasks) {
    openDuration = openDuration + currentDate.difference(task.createdDate);
  }

  return TasksMetric(
    totalTask: tasks.length,
    openTask: openTasks.length,
    taskAvgAge: openDuration.inDays,
    poorlyClosedTask: poorlyClosedTasksPercentage,
  );
});
