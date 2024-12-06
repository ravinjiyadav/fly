import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/data/constants/frequency_type.dart';
import 'package:taskit/src/data/models/task/follow_up_frequency.dart';
import 'package:taskit/src/data/models/task/task.dart';
import 'package:taskit/src/providers/notifiers/organization_preference_notifier.dart';

final timeLeftProvider =
    NotifierProvider.autoDispose.family<TimeLeftNotifier, String, Task>(
  TimeLeftNotifier.new,
);

class TimeLeftNotifier extends AutoDisposeFamilyNotifier<String, Task> {
  Timer? _timer;

  @override
  String build(Task arg) {
    final orgPreference = ref.watch(organizationPreferenceProvider);

    _startFollowUpTimer(
      baseTime: arg.createdDate,
      frequency: arg.followUp,
      isBasedOnReply: orgPreference.resetFollowUpTimerOnReply,
    );

    ref.onDispose(() {
      _timer?.cancel();
    });

    return _formatFollowUpTime(arg.dueDate);
  }

  void _startFollowUpTimer({
    required DateTime baseTime,
    required FollowUpFrequency frequency,
    required bool isBasedOnReply,
    DateTime? memberReplyTime,
  }) {
    _timer?.cancel(); // Cancel any existing timer

    // Determine the effective base time
    final effectiveBaseTime =
        isBasedOnReply && memberReplyTime != null ? memberReplyTime : baseTime;

    // Calculate the next follow-up time based on the frequency
    final nextFollowUpTime = _calculateNextFollowUpTime(
      baseTime: effectiveBaseTime,
      frequency: frequency,
    );

    // Calculate time left for the next follow-up
    final timeLeft = nextFollowUpTime.difference(DateTime.now());

    // Determine the update interval dynamically
    late Duration nextUpdateDuration;

    if (timeLeft.isNegative) {
      // Overdue: apply similar logic for updates
      if (timeLeft.abs().inMinutes < 60) {
        nextUpdateDuration = const Duration(minutes: 1); // Update every minute
      } else {
        final minutesUntilNextHour = 60 - timeLeft.abs().inMinutes % 60;
        nextUpdateDuration =
            Duration(minutes: minutesUntilNextHour); // Update hourly
      }
    } else {
      // Time left: adjust update intervals
      if (timeLeft.inMinutes < 60) {
        nextUpdateDuration = const Duration(minutes: 1); // Update every minute
      } else {
        final secondsUntilNextMinute = 60 - DateTime.now().second;
        nextUpdateDuration =
            Duration(seconds: secondsUntilNextMinute); // Update every minute
      }
    }

    // Schedule the next update
    _timer = Timer(nextUpdateDuration, () {
      // Update the state (formatted text)
      state = _formatFollowUpTime(nextFollowUpTime);

      // Restart the timer for continuous updates
      _startFollowUpTimer(
        baseTime: baseTime,
        frequency: frequency,
        isBasedOnReply: isBasedOnReply,
        memberReplyTime: memberReplyTime,
      );
    });
  }

  String _formatFollowUpTime(DateTime nextFollowUpTime) {
    final now = DateTime.now();
    final timeDifference = nextFollowUpTime.difference(now);

    if (timeDifference.isNegative) {
      // Overdue case
      final overdueMinutes = timeDifference.abs().inMinutes;
      final overdueHours = timeDifference.abs().inHours;
      final overdueDays = timeDifference.abs().inDays;

      if (overdueMinutes < 60) {
        return "$overdueMinutes min overdue";
      } else if(overdueHours < 24){
        return "$overdueHours hr ${overdueMinutes % 60} min overdue";
      }else{
        return "$overdueDays days overdue";
      }
    } else if (timeDifference.inMinutes == 0) {
      // "Now" case
      return "Now";
    } else {
      // Time left case
      final remainingMinutes = timeDifference.inMinutes;
      final remainingHours = timeDifference.inHours;
      if (remainingMinutes < 60) {
        return "$remainingMinutes min left";
      } else {
        return "$remainingHours hr ${remainingMinutes % 60} min left";
      }
    }
  }

  DateTime _calculateNextFollowUpTime({
    required DateTime baseTime,
    required FollowUpFrequency frequency,
  }) {
    switch (frequency.type) {
      case FrequencyType.hour:
        // Add hourly intervals to the base time until it's in the future
        return baseTime.add(Duration(hours: frequency.interval));
      case FrequencyType.day:
        // Add daily intervals
        return baseTime.add(Duration(days: frequency.interval));
      case FrequencyType.week:
        // Find the next occurrence of the specified week day
        return _nextWeekDay(baseTime: baseTime, weekDays: frequency.weekDays);
      case FrequencyType.month:
        // Find the next occurrence of the specified date in the month
        return _nextMonthDate(baseTime: baseTime, monthDates: frequency.dates);
      default:
        return baseTime; // Fallback to base time
    }
  }

// Helper: Find the next occurrence of a specific weekday
  DateTime _nextWeekDay({
    required DateTime baseTime,
    required List<int> weekDays,
  }) {
    final now = DateTime.now();
    for (int i = 0; i < 7; i++) {
      final candidateDate = now.add(Duration(days: i));
      if (weekDays.contains(candidateDate.weekday)) {
        return candidateDate;
      }
    }
    return now; // Fallback if no match found
  }

// Helper: Find the next occurrence of specific dates in a month
  DateTime _nextMonthDate({
    required DateTime baseTime,
    required List<int> monthDates,
  }) {
    final now = DateTime.now();
    final currentDay = now.day;

    // Find the next date in the current or next month
    final nextDate = monthDates.firstWhere(
      (date) => date > currentDay,
      orElse: () => monthDates.first,
    );

    if (nextDate > currentDay) {
      // If the date is in the current month
      return DateTime(now.year, now.month, nextDate);
    } else {
      // If the date is in the next month
      final nextMonth = now.month == 12 ? 1 : now.month + 1;
      final nextYear = now.month == 12 ? now.year + 1 : now.year;
      return DateTime(nextYear, nextMonth, nextDate);
    }
  }
}
