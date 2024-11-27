import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:taskit/src/providers/notifiers/tasks_notifier.dart';
import 'package:taskit/src/router/route_paths.dart';

import '../entry/task/task_list_tile.dart';

class TaskListView extends ConsumerStatefulWidget {
  const TaskListView({super.key});

  @override
  ConsumerState<TaskListView> createState() => _TaskListViewState();
}

class _TaskListViewState extends ConsumerState<TaskListView> {
  @override
  Widget build(BuildContext context) {
    final tasks = ref.watch(tasksProvider);

    return SliverList.separated(
      itemCount: tasks.length,
      separatorBuilder: (context, index) {
        return Divider(indent: 64, height: 8);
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
