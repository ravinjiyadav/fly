import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/data/constants/emoticon.dart';
import 'package:taskit/src/data/constants/entry_status.dart';
import 'package:taskit/src/data/constants/member_role.dart';
import 'package:taskit/src/data/models/member/member.dart';
import 'package:taskit/src/data/models/tag/tag.dart';
import 'package:taskit/src/data/models/task/task.dart';
import 'package:taskit/src/providers/box_providers.dart';
import 'package:taskit/src/providers/notifiers/members_notifier.dart';
import 'package:taskit/src/providers/notifiers/tags_notifier.dart';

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
        createdDate: DateTime.now().subtract(const Duration(days: 3)),
        dueDate: DateTime.now().add(const Duration(days: 7)),
        tag: const Tag(id: 1, label: "Design"),
        status: EntryStatus.open,
        members: [
          const Member(id: 1, name: "Alice", role: MemberRole.owner),
          const Member(id: 2, name: "Bob", role: MemberRole.assignee),
        ],
        haveUnreadEvent: true,
        followUpCount: 2,
      ),
      ...generateTasks(),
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

// Generate 30 tasks with varying data
  List<Task> generateTasks() {
    final list = List.generate(30, (index) {
      final taskTitle = "Task #${index + 1}: ${_getRandomTaskTitle()}";
      final taskDescription = _getRandomTaskDescription();
      final taskTag = _getRandomTag();
      final taskStatus = _getRandomStatus();
      final followUpCount = (index % 5) + 1;
      final emoticon = _getRandomEmoticon();
      final createdDate = DateTime.now().subtract(Duration(days: index * 2));
      final dueDate = createdDate.add(
          Duration(days: Random().nextInt(10) + 5)); // 5–14 days after creation

      DateTime? closedOn = taskStatus == EntryStatus.closed
          ? createdDate.add(Duration(
              days: Random().nextInt(15) + 1)) // 1–15 days after creation
          : null;

      // Adjust closedOn to allow it to be before or after dueDate
      if (closedOn != null && Random().nextBool()) {
        // Randomly decide if closedOn is before dueDate
        closedOn = dueDate.subtract(
            Duration(days: Random().nextInt(5) + 1)); // 1–5 days before dueDate
      }

      final members = _getRandomMembers();

      final searchIndex =[
        taskTitle.toLowerCase(),
        taskDescription.toLowerCase(),
        taskTag.label.toLowerCase(),
        emoticon.name.toLowerCase(),
        ...members.map((m)=>m.name.toLowerCase()),
      ].join(' ');

      return Task(
        id: index + 1,
        title: taskTitle,
        createdDate: createdDate,
        dueDate: dueDate,
        closedOn: closedOn,
        description: taskDescription,
        followUpCount: followUpCount,
        tag: taskTag,
        status: taskStatus,
        members: members,
        emoticon: emoticon,
        haveUnreadEvent: index % 4 == 0,
        searchIndex: searchIndex,
      );
    });

    list.shuffle();

    return list;
  }

// Helper functions for generating random data
  String _getRandomTaskTitle() {
    List<String> titles = [
      "Design the homepage",
      "Implement authentication",
      "Write unit tests for models",
      "Set up project architecture",
      "Research best practices for Flutter",
      "Fix layout issues on mobile",
      "Develop RESTful APIs",
      "Prepare presentation slides",
      "Conduct user testing",
      "Prepare project proposal",
      "Build user dashboard UI",
      "Integrate payment gateway",
      "Optimize database queries",
      "Refactor old codebase",
      "Create user onboarding flow",
      "Write API documentation",
      "Update dependencies in project",
      "Test for cross-platform compatibility",
      "Add dark mode support",
      "Improve app performance",
      "Create new landing page",
      "Develop mobile app settings page",
      "Set up CI/CD pipeline",
      "Design custom icons for the app",
      "Test and debug push notifications",
      "Create onboarding tutorial for users",
      "Implement multi-language support",
      "Design search functionality",
      "Integrate social media sharing",
      "Build notification system",
      "Create admin panel interface",
    ];

    return titles[Random().nextInt(titles.length)];
  }

  String _getRandomTaskDescription() {
    List<String> descriptions = [
      "Ensure that the design is mobile responsive.",
      "Integrate OAuth for secure login.",
      "Write tests for user models and API services.",
      "Set up MVC architecture and folder structure.",
      "Research Flutter performance optimizations.",
      "Fix alignment issues with widgets.",
      "Build endpoints for user registration and login.",
      "Create slides for stakeholder meeting.",
      "Organize feedback session with users.",
      "Outline project goals and deliverables.",
      "Design homepage UI for a better user experience.",
      "Implement secure authentication with JWT tokens.",
      "Create a dashboard for users to manage their data.",
      "Set up code quality checks and enforce best practices.",
      "Refactor old components to improve maintainability.",
      "Design user-friendly onboarding process.",
      "Write detailed documentation for the API.",
      "Update project dependencies to latest versions.",
      "Write tests for cross-platform compatibility.",
      "Develop a dark mode theme for the app.",
      "Improve loading speed and responsiveness of the app.",
      "Redesign landing page to improve conversions.",
      "Develop settings page for mobile app preferences.",
      "Set up automated CI/CD pipeline for deployment.",
      "Design custom icons that match the branding style.",
      "Test push notifications on multiple devices.",
      "Create an onboarding tutorial for new users.",
      "Integrate multiple languages in the app interface.",
      "Add search functionality for users to easily find content.",
      "Implement social media sharing features within the app.",
      "Build a notification system for alerts and updates.",
      "Create an admin panel to manage user activities and data.",
    ];

    return descriptions[Random().nextInt(descriptions.length)];
  }

  Tag _getRandomTag() {
    final tags = ref.read(tagsProvider);
    return tags[(DateTime.now().millisecondsSinceEpoch + 3) % tags.length];
  }

  EntryStatus _getRandomStatus() {
    final statuses = EntryStatus.values.toList()..remove(EntryStatus.draft);
    return statuses[
        (DateTime.now().millisecondsSinceEpoch + 4) % statuses.length];
  }

  Emoticon _getRandomEmoticon() {
    const emoticons = Emoticon.values;
    return emoticons[
        (DateTime.now().millisecondsSinceEpoch + 5) % emoticons.length];
  }

  List<Member> _getRandomMembers() {
    final members = ref.read(membersProvider);
    List<Member> taskMembers = [];
    final assignee =
        members[(DateTime.now().millisecondsSinceEpoch + 5) % members.length];

    taskMembers.add(assignee.copyWith(role: MemberRole.assignee));

    final crowd = members.toList()..remove(assignee);
    final count = (DateTime.now().millisecondsSinceEpoch + 6) % crowd.length;

    for (int i = 0; i < count; i++) {
      taskMembers.add(crowd[i]);
    }

    return taskMembers.toSet().toList();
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
