import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:taskit/src/data/constants/content_scope.dart';
import 'package:taskit/src/providers/entry_providers.dart';
import 'package:taskit/src/providers/notifiers/view_options_notifier.dart';
import 'package:taskit/src/router/route_paths.dart';

import 'metric_item_view.dart';

class MetricBar extends ConsumerWidget {
  const MetricBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final metrics = ref.watch(tasksMetricProvider);

    return BottomAppBar(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          MetricItem(
            value: '${metrics.openTask}',
            label: 'Open Tasks',
            onTap: () {
              ref.read(viewOptionsProvider(ContentScope.task).notifier).onOpenTaskTap();
            },
          ),
          MetricItem(
            value: '${metrics.taskAvgAge} Days',
            label: 'Avg Age',
          ),
          MetricItem(
            value: '${metrics.poorlyClosedTask}%',
            label: 'Poorly Closed',
            onTap: () {
              context.pushNamed(RoutePath.taskHistory);
            },
          ),
        ],
      ),
    );
  }
}
