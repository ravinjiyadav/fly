import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:taskit/src/branding/app_icons.dart';
import 'package:taskit/src/branding/widgets/sheet_appbar.dart';
import 'package:taskit/src/data/constants/entry_status.dart';
import 'package:taskit/src/data/models/task/task.dart';
import 'package:taskit/src/extensions/date_extensions.dart';
import 'package:taskit/src/utils/recase.dart';
import 'package:taskit/src/widgets/dialogs.dart';

class TaskInformationSheet extends StatelessWidget {
  const TaskInformationSheet({
    super.key,
    required this.task,
    required this.onDeleteTap,
  });

  final Task task;
  final VoidCallback onDeleteTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const SheetAppbar(title: 'Info'),
      body: ListView(
        children: [
          const Gap(16),
          Row(
            children: [
              Expanded(
                child: ListTile(
                  dense: true,
                  leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color:
                            Theme.of(context).colorScheme.surfaceContainerLow,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        LucideIcons.calendar,
                        size: 20,
                      )),
                  title: Text(task.dueDate.displayFormat()),
                ),
              ),
              if (task.tag != null)
                Expanded(
                  child: ListTile(
                    dense: true,
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color:
                            Theme.of(context).colorScheme.surfaceContainerLow,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        LucideIcons.tag,
                        size: 20,
                      ),
                    ),
                    title: Text(task.tag!.label),
                  ),
                ),
            ],
          ),
          ListTile(
            dense: true,
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerLow,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                LucideIcons.messageCircleReply,
                size: 20,
              ),
            ),
            title: const Text('Need Update Every 3 Hours'),
          ),
          for (final member in task.members)
            ListTile(
              dense: true,
              title: Text(member.name),
              trailing: Text(member.role.name.titleCase),
            ),
          if (task.status != EntryStatus.closed) ...[
            const Divider(),
            ListTile(
              leading: Icon(
                AppIcons.delete,
                color: Theme.of(context).colorScheme.error,
              ),
              title: Text(
                'Delete',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.error,
                    ),
              ),
              onTap: () {
                showDeleteConfirmationDialog(
                  context: context,
                  title: 'Delete!',
                  content: 'Are you sure to delete this task?',
                  onConfirm: () {
                    context.pop();
                    onDeleteTap.call();
                  },
                );
              },
            )
          ],
        ],
      ),
    );
  }
}
