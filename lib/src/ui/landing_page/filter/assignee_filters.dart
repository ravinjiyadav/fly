import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:taskit/src/branding/app_icons.dart';
import 'package:taskit/src/branding/widgets/app_list_tile.dart';
import 'package:taskit/src/data/constants/content_scope.dart';
import 'package:taskit/src/data/models/task/entry_member.dart';
import 'package:taskit/src/extensions/entry_extensions.dart';
import 'package:taskit/src/providers/notifiers/members_notifier.dart';
import 'package:taskit/src/providers/notifiers/view_options_notifier.dart';
import 'package:taskit/src/ui/entry/widgets/member_picker_sheet.dart';
import 'package:taskit/src/ui/landing_page/filter/members_stack.dart';
import 'package:taskit/src/widgets/dc_icon.dart';

class AssigneeFilters extends ConsumerWidget {
  const AssigneeFilters({
    super.key,
    this.scope = ContentScope.task,
  });

  final ContentScope scope;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final members = ref.watch(membersProvider);
    final selectedMembers = ref.watch(
        viewOptionsProvider(scope).select((s) => s.filter.member.options));
    Widget? trailing;

    bool toShowSearchableMembers = members.length > 4;

    if (toShowSearchableMembers) {
      if (selectedMembers.isEmpty) {
        trailing = TextButton(
          onPressed: () {
            _showMembersSheet(context, ref, selectedMembers);
          },
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Select'),
              Gap(4),
              DcIcon(AppIcons.upDownChevron),
            ],
          ),
        );
      } else {
        trailing = InkWell(
          onTap: () {
            _showMembersSheet(context, ref, selectedMembers);
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              MembersStack(members: selectedMembers),
              const DcIcon(AppIcons.upDownChevron),
            ],
          ),
        );
      }
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 16, right: 8),
          child: AppListTile(
            dense: false,
            title: const Text('Assignee'),
            trailing: trailing,
          ),
        ),
        if (!toShowSearchableMembers)
          SizedBox(
            height: 56,
            child: ListView.separated(
              padding: const EdgeInsets.only(left: 16),
              scrollDirection: Axis.horizontal,
              separatorBuilder: (context, index) {
                return const Gap(8);
              },
              itemBuilder: (context, index) {
                final member = members[index];

                return ChoiceChip(
                  label: Text(member.name),
                  selected: selectedMembers.contains(member),
                  onSelected: (bool flag) {
                    ref
                        .read(viewOptionsProvider(scope).notifier)
                        .updateMember(member.toEntryMember());
                  },
                );
              },
              itemCount: members.length,
            ),
          ),
      ],
    );
  }

  Future<void> _showMembersSheet(
    BuildContext context,
    WidgetRef ref,
    List<EntryMember> selected,
  ) async {
    showCupertinoModalBottomSheet(
      context: context,
      builder: (context) {
        return MemberPickerSheet(
          selected: selected,
          onSelected: (List<EntryMember> members) {
            ref
                .read(viewOptionsProvider(scope).notifier)
                .updateMembers(members);
          },
        );
      },
    );
  }
}
