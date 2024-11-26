import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/data/models/task/task.dart';
import 'package:taskit/src/providers/box_providers.dart';

final tasksProvider =
    NotifierProvider<TasksNotifier, List<Task>>(TasksNotifier.new);

class TasksNotifier extends Notifier<List<Task>> {
  @override
  List<Task> build() {
    final box = ref.read(taskBoxProvider);
    return box.all();
  }
}
