import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'metric_item_view.dart';

class MetricBar extends ConsumerWidget {
  const MetricBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return const BottomAppBar(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          MetricItem(value: '3', label: 'Open Tasks'),
          MetricItem(value: '8 Days', label: 'Avg Age'),
          MetricItem(value: '25%', label: 'Poorly Closed'),
        ],
      ),
    );
  }
}
