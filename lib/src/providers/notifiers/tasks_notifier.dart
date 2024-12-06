import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/data/constants/entry_status.dart';
import 'package:taskit/src/data/models/task/task.dart';
import 'package:taskit/src/data/source/mock/task_mock.dart';
import 'package:taskit/src/providers/box_providers.dart';

final tasksProvider =
    NotifierProvider<TasksNotifier, List<Task>>(TasksNotifier.new);

final taskProvider = StateProvider.autoDispose.family<Task?, int>((ref, id) {
  final tasks = ref.watch(tasksProvider);

  final index = tasks.indexWhere((t) => t.id == id);
  if (index == -1) {
    return null;
  }

  return tasks[index];
});

class TasksNotifier extends Notifier<List<Task>> {
  @override
  List<Task> build() {
    final box = ref.read(taskBoxProvider);

    List<Task> tasks = [
      ...TaskMock().generateTasks(ref),
    ];
    return [...tasks, ...box.all()];
  }

  void addDraft(Task task) {
    // save to box
    addTask(task);
  }

  void addTask(Task task) {
    final list = state.toList();
    final index = list.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      list.removeAt(index);
      list.insert(index, task);
      state = list;
    } else {
      state = [task, ...state];
    }
  }

  void closeTask(Task task) {
    final tasks = state.toList();

    final index = tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      final foundTask = tasks[index];
      tasks.removeAt(index);
      tasks.insert(
        index,
        foundTask.copyWith(
          status: EntryStatus.closed,
          closedOn: DateTime.now(),
        ),
      );
      state = tasks;
    }
  }

  void reOpenTask(Task task) {
    final tasks = state.toList();

    final index = tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      final foundTask = tasks[index];
      tasks.removeAt(index);
      tasks.insert(
        index,
        foundTask.copyWith(
          status: EntryStatus.open,
          reOpenedOn: DateTime.now(),
        ),
      );
      state = tasks;
    }
  }

  void deleteTask(Task task) {
    final tasks = state.toList();
    tasks.remove(task);

    state = tasks;
  }
}
