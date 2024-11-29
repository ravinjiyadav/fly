import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/data/constants/emoticon.dart';
import 'package:taskit/src/data/constants/entry_status.dart';
import 'package:taskit/src/data/constants/member_role.dart';
import 'package:taskit/src/data/models/member/member.dart';
import 'package:taskit/src/data/models/tag/tag.dart';
import 'package:taskit/src/data/models/task/task.dart';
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
      Task(
        id: 1,
        title: "Design Home Page",
        description: "Create a responsive design for the home page.",
        emoticon: Emoticon.happy,
        createdDate: DateTime.now().subtract(Duration(days: 3)),
        dueDate: DateTime.now().add(Duration(days: 7)),
        tag: Tag(id: 1, label: "Design"),
        status: EntryStatus.open,
        members: [
          Member(id: 1, name: "Alice", role: MemberRole.owner),
          Member(id: 2, name: "Bob", role: MemberRole.assignee),
        ],
        haveUnreadEvent: true,
        followUpCount: 2,
        // messages: [
        //   ChatMessage(
        //     id: 1,
        //     text: "Ensure mobile responsiveness.",
        //     author: Member(id: 2, name: "Bob", role: MemberRole.assignee),
        //     createdAt: DateTime.now().subtract(Duration(days: 2)),
        //   ),
        // ],
      ),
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
}
