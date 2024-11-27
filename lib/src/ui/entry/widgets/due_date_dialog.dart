import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:taskit/src/branding/widgets/app_list_tile.dart';
import 'package:taskit/src/data/models/task/pickable_date.dart';
import 'package:taskit/src/extensions/date_extensions.dart';

class DueDateDialog extends StatelessWidget {
  const DueDateDialog({
    super.key,
    required this.onDateSelected,
    this.selected,
  });

  final DateTime? selected;
  final ValueChanged<DateTime> onDateSelected;

  @override
  Widget build(BuildContext context) {
    List<PickableDates> dates = [
      PickableDates(
          label: 'Tomorrow',
          dateTime: DateTime.now().add(const Duration(days: 1))),
      PickableDates(label: 'End of this week', dateTime: getEndOfWeek()),
      PickableDates(
          label: 'In One week',
          dateTime: DateTime.now().add(const Duration(days: 7))),
      const PickableDates(label: 'Custom...'),
    ];

    return AlertDialog(
      titlePadding: const EdgeInsets.only(left: 16, right: 16, top: 8),
      contentPadding: const EdgeInsets.only(left: 8, right: 16, bottom: 16),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Due Date', style: Theme.of(context).textTheme.bodyLarge),
          TextButton(
            onPressed: () => context.pop(),
            child: const Text('Close'),
          ),
        ],
      ),
      content: SingleChildScrollView(
        child: ListBody(
          children: [
            if (selected != null) ...[
              AppListTile(
                leading: const Icon(
                  LucideIcons.calendar,
                  size: 20,
                ),
                title: Text(selected!.displayFormat()),
              ),
              const Divider(),
            ],
            for (final date in dates)
              AppListTile(
                dense: false,
                leading: const Icon(
                  LucideIcons.calendar,
                  size: 20,
                ),
                title: Row(
                  children: [
                    Text(date.label,
                        style: Theme.of(context).textTheme.bodyMedium),
                    const Gap(8),
                    Text(
                      date.dateTime?.displayFormat() ?? '',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.outline),
                    ),
                  ],
                ),
                onTap: () {
                  if (date.dateTime != null) {
                    onDateSelected.call(date.dateTime!);
                    Navigator.of(context).pop();
                  }
                },
              ),
          ],
        ),
      ),
    );
  }

  DateTime getEndOfWeek() {
    DateTime now = DateTime.now();
    int daysUntilSunday = DateTime.sunday - now.weekday;

    // Move to the end of Sunday (last millisecond of the day)
    DateTime endOfWeek = DateTime(
        now.year, now.month, now.day + daysUntilSunday, 23, 59, 59, 999);
    return endOfWeek;
  }
}
