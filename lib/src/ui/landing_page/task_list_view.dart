import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sticky_header/flutter_sticky_header.dart';
import 'package:go_router/go_router.dart';
import 'package:sliver_tools/sliver_tools.dart';
import 'package:taskit/src/data/constants/entry_group.dart';
import 'package:taskit/src/data/models/task/task.dart';
import 'package:taskit/src/providers/entry_providers.dart';
import 'package:taskit/src/router/route_paths.dart';
import 'package:taskit/src/ui/landing_page/widget/task_header_view.dart';

import '../entry/task/task_list_tile.dart';

class TaskListView extends ConsumerStatefulWidget {
  const TaskListView({super.key});

  @override
  ConsumerState<TaskListView> createState() => _TaskListViewState();
}

class _TaskListViewState extends ConsumerState<TaskListView> {
  @override
  Widget build(BuildContext context) {
    final groupedTasks = ref.watch(groupedTasksProvider);

    if (groupedTasks.length == 1 &&
        groupedTasks.entries.first.key == EntryGroup.none) {
      final tasks = groupedTasks.entries.first.value;

      return _TaskSliverList(tasks: tasks);
    }

    final taskEntries = groupedTasks.entries.toList();

    return MultiSliver(children: [
      ...List.generate(taskEntries.length, (int index) {
        return SliverStickyHeader.builder(
          builder: (context, state) => TaskHeaderView(
            state: state,
            header: taskEntries[index].key,
          ),
          sliver: _TaskSliverList(tasks: taskEntries[index].value),
        );
      }),
    ]);
  }
}

class _TaskSliverList extends StatelessWidget {
  const _TaskSliverList({
    super.key,
    required this.tasks,
  });

  final List<Task> tasks;

  @override
  Widget build(BuildContext context) {
    return SliverList.separated(
      itemCount: tasks.length,
      separatorBuilder: (context, index) {
        return const Divider(indent: 64, height: 8);
      },
      itemBuilder: (context, index) {
        final task = tasks[index];

        return TaskListTile(
          task: task,
          onTap: () {
            context.pushNamed(RoutePath.taskDetail, extra: task);
          },
        );
      },
    );
  }
}
