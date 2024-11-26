import '../../constants/frequency_type.dart';

class TaskFollowUp {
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
}
