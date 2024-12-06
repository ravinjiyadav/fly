import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:taskit/src/branding/app_colors.dart';
import 'package:taskit/src/branding/spacings.dart';
import 'package:taskit/src/data/constants/task_role.dart';
import 'package:taskit/src/utils/recase.dart';

class MemberRoleView extends StatefulWidget {
  const MemberRoleView({
    super.key,
    this.role,
    required this.onChanged,
    this.isNotice = false,
  });

  final TaskRole? role;
  final ValueChanged<TaskRole> onChanged;
  final bool isNotice;

  @override
  State<MemberRoleView> createState() => _MemberRoleViewState();
}

class _MemberRoleViewState extends State<MemberRoleView> {
  late TaskRole role;

  @override
  void initState() {
    super.initState();
    role = widget.role ?? TaskRole.viewer;
  }

  @override
  Widget build(BuildContext context) {
    final style = switch (role) {
      TaskRole.assignee => Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.primary,
            fontWeight: FontWeight.w600,
          ),
      TaskRole.viewer => Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.primary,
          ),
      _ => Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppColors.crimsonRed,
          )
    };

    final bgColor = switch (role) {
      TaskRole.assignee =>
        Theme.of(context).colorScheme.primaryContainer.lighten(15),
      TaskRole.viewer => Theme.of(context).colorScheme.surfaceContainer,
      _ => AppColors.crimsonRedBg
    };

    return InkWell(
      onTap: () {
        setState(() {
          role = switch (role) {
            TaskRole.assignee => TaskRole.viewer,
            TaskRole.viewer => TaskRole.reviewer,
            TaskRole.reviewer =>
              widget.isNotice ? TaskRole.viewer : TaskRole.assignee,
            TaskRole.owner => TaskRole.assignee,
          };
          widget.onChanged.call(role);
        });
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              role.name.titleCase,
              style: style,
            ),
            Gap(context.xsI),
            const Icon(LucideIcons.chevronsUpDown,size: 18,)
          ],
        ),
      ),
    );
  }
}
