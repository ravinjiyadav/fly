import 'package:equatable/equatable.dart';

class TasksMetric extends Equatable {
  const TasksMetric({
    this.totalTask = 0,
    this.openTask = 0,
    this.poorlyClosedTask = 0,
    this.taskAvgAge = 0,
  });

  final int totalTask;
  final int openTask;
  final int poorlyClosedTask;
  final int taskAvgAge;

  @override
  List<Object?> get props => [];
}
