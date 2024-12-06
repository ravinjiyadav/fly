import 'package:collection/collection.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/data/constants/content_scope.dart';
import 'package:taskit/src/data/constants/entry_group.dart';
import 'package:taskit/src/data/constants/entry_status.dart';
import 'package:taskit/src/data/constants/sort_by.dart';
import 'package:taskit/src/data/constants/sort_order.dart';
import 'package:taskit/src/data/constants/task_role.dart';
import 'package:taskit/src/data/models/task/entry.dart';
import 'package:taskit/src/data/models/task/entry_member.dart';
import 'package:taskit/src/logger/dc_logger.dart';
import 'package:taskit/src/providers/notifiers/notices_notifier.dart';
import 'package:taskit/src/providers/notifiers/search_keyword_notifier.dart';
import 'package:taskit/src/providers/notifiers/view_options_notifier.dart';

import '../data/models/filters/filter.dart';
import '../data/models/task/notice.dart';
import '../data/models/task/task.dart';
import '../data/models/task/tasks_metric.dart';
import 'notifiers/tasks_notifier.dart';

final groupedTasksProvider = StateProvider.autoDispose
    .family<Map<dynamic, List<Task>>, ContentScope>((ref, scope) {
  final viewOptions = ref.watch(viewOptionsProvider(scope));

  final searchKeyword = ref.watch(searchKeywordProvider(scope));

  logD('Group task search keyword $searchKeyword');

  final tasks = ref.watch(tasksProvider.select(
    (s) => s
        .where((test) =>
            test.status != EntryStatus.closed &&
            _filterValidationCondition(test, viewOptions.filter) &&
            _searchKeywordFilter(test, searchKeyword))
        .toList(),
  ));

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

final groupedNoticesProvider =
    StateProvider.autoDispose<Map<dynamic, List<Notice>>>((ref) {
  const scope = ContentScope.notice;

  final viewOptions = ref.watch(viewOptionsProvider(scope));

  final searchKeyword = ref.watch(searchKeywordProvider(scope));

  logD('Group task search keyword $searchKeyword');

  final notices = ref.watch(noticesProvider.select(
    (s) => s
        .where((test) =>
            _filterValidationCondition(test, viewOptions.filter) &&
            _searchKeywordFilter(test, searchKeyword))
        .toList(),
  ));

  switch (viewOptions.sortBy) {
    case SortBy.taskAge:
      viewOptions.sortOrder == SortOrder.asc
          ? notices.sortByCompare(
              (task) => task.createdDate, (a, b) => a.compareTo(b))
          : notices.sortByCompare(
              (task) => task.createdDate, (a, b) => b.compareTo(a));
      break;
    case SortBy.dueDate:
      viewOptions.sortOrder == SortOrder.asc
          ? notices.sortByCompare(
              (task) => task.dueDate, (a, b) => a.compareTo(b))
          : notices.sortByCompare(
              (task) => task.dueDate, (a, b) => b.compareTo(a));
      break;
    case SortBy.followUpCount:
      break;
  }

  return switch (viewOptions.groupBy) {
    EntryGroup.emoticons =>
      groupBy(notices, (Notice notice) => notice.emoticon),
    _ => {EntryGroup.none: notices}
  };
});

Map<EntryMember, List<Task>> _groupByAssignee(List<Task> tasks) {
  Map<EntryMember, List<Task>> groupedByMember = {};

  for (var task in tasks) {
    for (var member in task.members) {
      if (member.role == TaskRole.assignee) {
        groupedByMember.putIfAbsent(member, () => []).add(task);
      }
    }
  }

  return groupedByMember;
}

bool _filterValidationCondition(TEntry entry, Filter filter) {
  // Check emoticon filter
  if (filter.emoticon.options.isNotEmpty) {
    final emoticonFilter = filter.emoticon;
    if (emoticonFilter.include &&
        !emoticonFilter.options.contains(entry.emoticon)) {
      return false; // Task emoticon not in include filter
    }
    if (!emoticonFilter.include &&
        emoticonFilter.options.contains(entry.emoticon)) {
      return false; // Task emoticon in exclude filter
    }
  }

  if (entry is Task) {
    // Check tag filter
    if (filter.tag.options.isNotEmpty) {
      final tagFilter = filter.tag;
      if (entry.tag == null) {
        return false; // No tag in task, but filter expects tags
      }
      if (tagFilter.include && !tagFilter.options.contains(entry.tag)) {
        return false; // Task tag not in include filter
      }
      if (!tagFilter.include && tagFilter.options.contains(entry.tag)) {
        return false; // Task tag in exclude filter
      }
    }
  }

  // Check member filter
  if (filter.member.options.isNotEmpty) {
    final memberFilter = filter.member;
    final taskMemberIds = entry.members.map((m) => m.id).toList();
    final filterMemberIds = memberFilter.options.map((m) => m.id).toList();
    if (memberFilter.include && !taskMemberIds.any(filterMemberIds.contains)) {
      return false; // No matching member in include filter
    }
    if (!memberFilter.include && taskMemberIds.any(filterMemberIds.contains)) {
      return false; // Matching member in exclude filter
    }
  }

  return true; // Task satisfies all filter conditions
}

bool _searchKeywordFilter(TEntry entry, String keyword) {
  if (keyword.isEmpty) {
    return true;
  }

  return entry.searchIndex.contains(keyword.toLowerCase());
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
