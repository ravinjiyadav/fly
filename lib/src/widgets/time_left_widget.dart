import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/providers/notifiers/time_left_notifier.dart';

import '../data/models/task/task.dart';

class TimeLeftWidget extends ConsumerWidget {
  const TimeLeftWidget({
    super.key,
    required this.task,
    this.style,
  });

  final Task task;
  final TextStyle? style;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timeLeft = ref.watch(timeLeftProvider(task));

    return Text(
      timeLeft,
      style: style ?? Theme.of(context).textTheme.labelSmall,
    );
  }
}
