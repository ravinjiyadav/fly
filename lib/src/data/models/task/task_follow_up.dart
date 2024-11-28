import 'package:equatable/equatable.dart';

import '../../constants/frequency_type.dart';

class TaskFollowUp extends Equatable {
  final FrequencyType frequencyType;
  final int everyDuration;
  final List<int> weekDays;
  final List<int> dates;

  const TaskFollowUp({
    this.frequencyType = FrequencyType.hour,
    this.everyDuration = 1,
    this.weekDays = const [],
    this.dates = const [],
  });

  TaskFollowUp copyWith({
    FrequencyType? frequencyType,
    int? everyDuration,
    List<int>? weekDays,
    List<int>? dates,
  }) {
    return TaskFollowUp(
      frequencyType: frequencyType ?? this.frequencyType,
      everyDuration: everyDuration ?? this.everyDuration,
      weekDays: weekDays ?? this.weekDays,
      dates: dates ?? this.dates,
    );
  }

  @override
  List<Object?> get props => [frequencyType, everyDuration, weekDays, dates];
}
