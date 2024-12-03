import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:taskit/src/branding/app_colors.dart';
import 'package:taskit/src/branding/app_icons.dart';
import 'package:taskit/src/data/constants/entry_status.dart';
import 'package:taskit/src/data/constants/member_role.dart';
import 'package:taskit/src/data/models/task/task.dart';
import 'package:taskit/src/extensions/entry_extensions.dart';
import 'package:taskit/src/extensions/kt_extensions.dart';
import 'package:taskit/src/extensions/string_extensions.dart';
import 'package:taskit/src/localization/store/localization_extension.dart';
import 'package:taskit/src/localization/store/string_key.dart';
import 'package:taskit/src/providers/notifiers/tasks_notifier.dart';
import 'package:taskit/src/widgets/dialogs.dart';
import 'package:taskit/src/widgets/expression_icon.dart';
import 'package:taskit/src/widgets/time_ago_widget.dart';

class TaskListTile extends ConsumerWidget {
  const TaskListTile({
    super.key,
    this.unreadComment = true,
    required this.onTap,
    required this.task,
  });

  final bool unreadComment;
  final VoidCallback onTap;
  final Task task;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final assignee =
        task.members.firstWhereOrNull((e) => e.role == MemberRole.assignee);

    return _TaskListSlidable(
      onAskQuestionAction: () {},
      onDeleteAction: () {
        ref.read(tasksProvider.notifier).deleteTask(task);
      },
      onCloseTaskAction: () {
        ref.read(tasksProvider.notifier).closeTask(task);
      },
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
        leading: ExpressionIcon(
          bgColor: task.tag?.color.toColor ??
              Theme.of(context).colorScheme.secondary,
          emoji: task.emoticon.toEmoji(),
          initial: assignee?.name.initials() ?? '',
          followUpCount: task.followUpCount,
          size: 48,
          onTap: () {},
        ),
        horizontalTitleGap: 6,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                task.title,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (unreadComment)
                  Container(
                    width: 16,
                    height: 6,
                    decoration: const BoxDecoration(
                        color: Colors.blue, shape: BoxShape.circle),
                  ),
                TimeAgoWidget(
                  dateTime: task.createdDate,
                  style: Theme.of(context)
                      .textTheme
                      .labelSmall
                      ?.copyWith(color: unreadComment ? Colors.blue : null),
                ),
              ],
            ),
          ],
        ),
        subtitle: Row(
          children: [
            Expanded(
              child: Text(
                task.description,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            const Gap(4),
            if (task.status == EntryStatus.draft)
              Text(
                'Drafted',
                style: Theme.of(context)
                    .textTheme
                    .labelSmall
                    ?.copyWith(color: Theme.of(context).colorScheme.secondary),
              )
            else
              const Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(LucideIcons.messageCircleReply, size: 20),
                  Gap(4),
                  Text('2 hours'),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _TaskListSlidable extends StatelessWidget {
  const _TaskListSlidable({
    super.key,
    required this.child,
    required this.onDeleteAction,
    required this.onAskQuestionAction,
    required this.onCloseTaskAction,
  });

  final Widget child;
  final VoidCallback onDeleteAction;
  final VoidCallback onAskQuestionAction;
  final VoidCallback onCloseTaskAction;

  @override
  Widget build(BuildContext context) {
    return Slidable(
      key: UniqueKey(),
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        dismissible: DismissiblePane(onDismissed: () {
          onCloseTaskAction.call();
        }),
        children: [
          SlidableAction(
            icon: AppIcons.delete,
            label: StringKey.delete.tr(),
            backgroundColor: Theme.of(context).colorScheme.errorContainer,
            foregroundColor: Theme.of(context).colorScheme.onErrorContainer,
            onPressed: (_) {
              showDeleteConfirmationDialog(
                context: context,
                title: 'Delete!',
                content: 'Are you sure to delete this task?',
                onConfirm: () {
                  onDeleteAction.call();
                },
              );
            },
          ),
          SlidableAction(
            icon: AppIcons.closeTask,
            label: StringKey.close.tr(),
            backgroundColor: AppColors.positiveGreen,
            foregroundColor: Theme.of(context).colorScheme.onErrorContainer,
            onPressed: (_) {
              onCloseTaskAction.call();
            },
          ),
        ],
      ),
      startActionPane: ActionPane(
        motion: const ScrollMotion(),
        children: [
          SlidableAction(
            onPressed: (_) {
              onAskQuestionAction.call();
            },
            backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
            foregroundColor: Theme.of(context).colorScheme.onSurface,
            icon: AppIcons.askQuestion,
            label: StringKey.askQuestion.tr(),
          ),
        ],
      ),
      child: child,
    );
  }
}
