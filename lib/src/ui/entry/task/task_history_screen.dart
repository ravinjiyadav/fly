import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/providers/entry_providers.dart';
import 'package:taskit/src/ui/landing_page/widget/task_sliver_list.dart';

class TaskHistoryScreen extends ConsumerStatefulWidget {
  const TaskHistoryScreen({super.key});

  @override
  ConsumerState<TaskHistoryScreen> createState() => _TaskHistoryScreenState();
}

class _TaskHistoryScreenState extends ConsumerState<TaskHistoryScreen> {
  @override
  Widget build(BuildContext context) {
    final tasks = ref.watch(closedTasksProviders);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Task History'),
      ),
      body: CustomScrollView(
        slivers: [
          TaskSliverList(tasks: tasks),
        ],
      ),
    );
  }
}
