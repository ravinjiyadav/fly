import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:taskit/src/data/models/task/task.dart';
import 'package:taskit/src/router/route_paths.dart';
import 'package:taskit/src/ui/entry/task/task_list_tile.dart';

class TaskSliverList extends StatelessWidget {
  const TaskSliverList({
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
