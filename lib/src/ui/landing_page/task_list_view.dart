import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sticky_header/flutter_sticky_header.dart';
import 'package:sliver_tools/sliver_tools.dart';
import 'package:taskit/src/data/constants/content_scope.dart';
import 'package:taskit/src/data/constants/entry_group.dart';
import 'package:taskit/src/providers/entry_providers.dart';
import 'package:taskit/src/ui/landing_page/widget/task_header_view.dart';

import 'widget/task_sliver_list.dart';

class TaskListView extends ConsumerStatefulWidget {
  const TaskListView({super.key}) : scope = ContentScope.task;

  const TaskListView.closedTask({super.key}) : scope = ContentScope.closedTask;

  final ContentScope scope;

  @override
  ConsumerState<TaskListView> createState() => _TaskListViewState();
}

class _TaskListViewState extends ConsumerState<TaskListView> {
  @override
  Widget build(BuildContext context) {
    final groupedTasks = ref.watch(groupedTasksProvider(widget.scope));

    if (groupedTasks.length == 1 &&
        groupedTasks.entries.first.key == EntryGroup.none) {
      final tasks = groupedTasks.entries.first.value;

      return TaskSliverList(tasks: tasks);
    }

    final taskEntries = groupedTasks.entries.toList();

    return MultiSliver(children: [
      ...List.generate(taskEntries.length, (int index) {
        return SliverStickyHeader.builder(
          builder: (context, state) => TaskHeaderView(
            state: state,
            header: taskEntries[index].key,
          ),
          sliver: TaskSliverList(tasks: taskEntries[index].value),
        );
      }),
    ]);
  }
}
