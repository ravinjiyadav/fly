import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:taskit/src/branding/app_icons.dart';
import 'package:taskit/src/branding/widgets/app_list_tile.dart';
import 'package:taskit/src/data/constants/follow_up_start_point.dart';
import 'package:taskit/src/providers/notifiers/organization_preference_notifier.dart';
import 'package:taskit/src/utils/recase.dart';
import 'package:taskit/src/widgets/dc_icon.dart';

class ResetFollowUpTimerTile extends ConsumerWidget {
  const ResetFollowUpTimerTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final flag = ref.watch(organizationPreferenceProvider
        .select((s) => s.resetFollowUpTimerOnReply));

    return AppListTile(
      leading: const DcIcon.filled(AppIcons.followUp),
      title: const Text('Reset Follow-Up Timer On'),
      trailing: MenuAnchor(
        consumeOutsideTap: true,
        alignmentOffset: const Offset(-20, 8),
        menuChildren: [
          for (final entry in FollowUpStartPoint.values)
            MenuItemButton(
              child: Text(entry.name.titleCase),
              onPressed: () {
                ref
                        .read(organizationPreferenceProvider.notifier)
                        .resetFollowUpTimerOnReply =
                    entry == FollowUpStartPoint.assigneeReply;
              },
            ),
        ],
        builder: (
          BuildContext context,
          MenuController controller,
          Widget? child,
        ) {
          return InkWell(
            onTap: () {
              controller.open();
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  (flag
                          ? FollowUpStartPoint.assigneeReply
                          : FollowUpStartPoint.createDate)
                      .name
                      .titleCase,
                ),
                const Gap(4),
                const DcIcon(
                  AppIcons.upDownChevron,
                  size: 16,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
