import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:taskit/src/branding/app_icons.dart';
import 'package:taskit/src/branding/spacings.dart';
import 'package:taskit/src/branding/widgets/sheet_appbar.dart';
import 'package:taskit/src/data/constants/entry_status.dart';
import 'package:taskit/src/data/models/task/notice.dart';
import 'package:taskit/src/extensions/date_extensions.dart';
import 'package:taskit/src/utils/recase.dart';
import 'package:taskit/src/widgets/dialogs.dart';

class NoticeInformationSheet extends StatelessWidget {
  const NoticeInformationSheet({
    super.key,
    required this.notice,
    required this.onDeleteTap,
  });

  final Notice notice;
  final VoidCallback onDeleteTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const SheetAppbar(title: 'Info'),
      body: ListView(
        children: [
          Gap(context.topGap),
          ListTile(
            dense: true,
            leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerLow,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  LucideIcons.calendar,
                  size: 20,
                )),
            title: Text(notice.dueDate.displayFormat()),
          ),
          for (final member in notice.members)
            ListTile(
              dense: true,
              title: Text(member.name),
              trailing: Text(member.role.name.titleCase),
            ),
          if (notice.status != EntryStatus.closed) ...[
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
                  content: 'Are you sure to delete this notice?',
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
