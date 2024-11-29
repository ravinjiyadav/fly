import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timeago/timeago.dart' as timeago;

final timeAgoProvider =
    NotifierProvider.autoDispose.family<TimeAgoNotifier, String, DateTime>(
  TimeAgoNotifier.new,
);

class TimeAgoNotifier extends AutoDisposeFamilyNotifier<String, DateTime> {
  Timer? _timer;

  void _startTimer(DateTime dateTime) {
    _timer?.cancel(); // Cancel any existing timer

    final durationSinceEvent = DateTime.now().difference(dateTime);
    late Duration nextUpdateDuration;

    if (durationSinceEvent.inMinutes < 59) {
      // If less than an hour, update every 30 seconds
      nextUpdateDuration = const Duration(seconds: 30);
    } else if (durationSinceEvent.inHours < 24) {
      // If less than a day, update every hour
      final minutesUntilNextHour = 60 - durationSinceEvent.inMinutes % 60;
      nextUpdateDuration = Duration(minutes: minutesUntilNextHour);
    } else {
      // If more than a day, update every 24 hours
      final hoursUntilNextDay = 24 - durationSinceEvent.inHours % 24;
      nextUpdateDuration = Duration(hours: hoursUntilNextDay);
    }

    // Schedule the next update
    _timer = Timer(nextUpdateDuration, () {
      state = timeago.format(dateTime);
      _startTimer(dateTime); // Schedule the next update
    });
  }

  @override
  String build(DateTime arg) {
    _startTimer(arg);
    ref.onDispose(() {
      _timer?.cancel();
    });

    return timeago.format(arg);
  }
}
