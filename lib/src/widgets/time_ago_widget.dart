import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/notifiers/time_ago_notifier.dart';

class TimeAgoWidget extends ConsumerWidget {
  const TimeAgoWidget({
    super.key,
    required this.dateTime,
    this.style,
  });

  final DateTime dateTime;
  final TextStyle? style;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timeAgo = ref.watch(timeAgoProvider(dateTime));

    return Text(
      timeAgo,
      style: style ??
          Theme.of(context).textTheme.labelSmall?.copyWith(color: Colors.blue),
    );
  }
}
