import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:taskit/src/branding/app_icons.dart';
import 'package:taskit/src/data/models/task/task.dart';
import 'package:taskit/src/extensions/entry_extensions.dart';
import 'package:taskit/src/ui/chat/chat_list_view.dart';

import '../widgets/whatsapp_chat_box.dart';
import 'task_information_sheet.dart';

class TaskDetailScreen extends StatefulWidget {
  const TaskDetailScreen({super.key, required this.task});

  final Task task;

  @override
  State<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends State<TaskDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: InkWell(
          onTap: () {
            // Navigator.of(context).push(MaterialPageRoute(builder: (_) {
            //   return TaskCreateScreen(task: widget.task);
            // }));
          },
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  widget.task.emoticon.toEmoji(),
                  style: TextStyle(
                    fontSize: Theme.of(context).textTheme.titleLarge?.fontSize,
                  ),
                ),
              ),
              Gap(4),
              Flexible(child: Text(widget.task.title)),
            ],
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              showCupertinoModalBottomSheet(
                  context: context,
                  builder: (_) {
                    return TaskInformationSheet(task: widget.task);
                  });
            },
            icon: Icon(
              AppIcons.info,
              size: 24,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverGap(12),
            // SliverToBoxAdapter(
            //   child: Padding(
            //     padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 8),
            //     child: Text(widget.task.title,style: Theme.of(context).textTheme.bodyLarge,),
            //   ),
            // ),
            SliverToBoxAdapter(
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 16),
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainer),
                child: Text(widget.task.description),
              ),
            ),

            SliverGap(16),
            ChatListView(entryId: widget.task.id),
          ],
        ),
      ),
      bottomNavigationBar: WhatsAppChatBox(),
    );
  }
}
