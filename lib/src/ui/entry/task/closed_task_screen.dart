import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:taskit/src/ui/landing_page/task_list_view.dart';
import 'package:taskit/src/widgets/search_filter_bar.dart';

class ClosedTaskScreen extends ConsumerStatefulWidget {
  const ClosedTaskScreen({super.key});

  @override
  ConsumerState<ClosedTaskScreen> createState() => _TaskHistoryScreenState();
}

class _TaskHistoryScreenState extends ConsumerState<ClosedTaskScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task History'),
      ),
      body: const CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: SearchFilterBar.closedTask()),
          TaskListView.closedTask(),
          SliverGap(kToolbarHeight),
        ],
      ),
    );
  }
}
