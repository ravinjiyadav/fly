import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:taskit/src/branding/app_icons.dart';
import 'package:taskit/src/data/models/task/task.dart';
import 'package:taskit/src/extensions/entry_extensions.dart';
import 'package:taskit/src/providers/notifiers/chat_notifier.dart';
import 'package:taskit/src/providers/notifiers/tasks_notifier.dart';
import 'package:taskit/src/router/route_paths.dart';
import 'package:taskit/src/ui/chat/chat_list_view.dart';

import '../widgets/whatsapp_chat_box.dart';
import 'task_information_sheet.dart';

class TaskDetailScreen extends ConsumerStatefulWidget {
  const TaskDetailScreen({super.key, required this.task});

  final Task task;

  @override
  ConsumerState<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends ConsumerState<TaskDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final task = ref.watch(taskProvider(widget.task.id));

    final chats = ref.watch(chatProvider);
    final chatsNotifier = ref.read(chatProvider.notifier);

    if (task == null) {
      return const Scaffold(
        body: Center(
          child: Text('Task Not Found!'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: InkWell(
          onTap: () {
            context.pushNamed(RoutePath.createEntry, extra: task);
          },
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  task.emoticon.toEmoji(),
                  style: TextStyle(
                    fontSize: Theme.of(context).textTheme.titleLarge?.fontSize,
                  ),
                ),
              ),
              const Gap(4),
              Flexible(child: Text(task.title)),
            ],
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              showCupertinoModalBottomSheet(
                context: context,
                builder: (_) {
                  return TaskInformationSheet(
                    task: task,
                    onDeleteTap: () {
                      ref.read(tasksProvider.notifier).deleteTask(task);
                      context.pop();
                    },
                  );
                },
              );
            },
            icon: const Icon(
              AppIcons.info,
              size: 24,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // const SliverGap(12),
            //  SliverToBoxAdapter(
            //    child: Container(
            //      margin: const EdgeInsets.symmetric(horizontal: 16),
            //      padding:
            //          const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            //      decoration: BoxDecoration(
            //          color: Theme.of(context).colorScheme.surfaceContainer),
            //      child: Text(task.description),
            //    ),
            //  ),
            //  const SliverGap(16),//

            Expanded(child: ChatListView(entryId: task.id, chats: chats)),

            WhatsAppChatBox(chatsNotifier),
          ],
        ),
      ),
      // bottomNavigationBar: const WhatsAppChatBox(),
    );
  }
}
