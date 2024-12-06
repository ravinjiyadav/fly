import 'package:equatable/equatable.dart';

import '../../constants/frequency_type.dart';

class FollowUpFrequency extends Equatable {
  final FrequencyType type;
  final int interval;
  final List<int> weekDays;
  final List<int> dates;

  const FollowUpFrequency({
    this.type = FrequencyType.hour,
    this.interval = 1,
    this.weekDays = const [],
    this.dates = const [],
  });

  FollowUpFrequency copyWith({
    FrequencyType? type,
    int? interval,
    List<int>? weekDays,
    List<int>? dates,
  }) {
    return FollowUpFrequency(
      type: type ?? this.type,
      interval: interval ?? this.interval,
      weekDays: weekDays ?? this.weekDays,
      dates: dates ?? this.dates,
    );
  }

  @override
  List<Object?> get props => [type, interval, weekDays, dates];
}
