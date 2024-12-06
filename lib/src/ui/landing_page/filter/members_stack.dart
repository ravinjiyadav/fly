import 'package:flutter/material.dart';
import 'package:taskit/src/branding/app_colors.dart';
import 'package:taskit/src/data/models/task/entry_member.dart';
import 'package:taskit/src/extensions/string_extensions.dart';

class MembersStack extends StatelessWidget {
  const MembersStack({
    super.key,
    this.members = const [],
    this.offset = 12.0,
    this.limit = 3,
    this.size = 40,
  });

  final List<EntryMember> members;
  final double offset;
  final int limit;
  final double size;

  @override
  Widget build(BuildContext context) {
    final isOverflow = members.length > limit;
    final len = members.length.clamp(0, limit);

    return Transform.translate(
      offset: Offset((len - 1) * offset, 0),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          for (int i = 0; i < len; i++) ...[
            Transform.translate(
              offset: Offset(-(i * offset), 0),
              child: MemberAvatar(
                color: AppColors.bgColors[i % AppColors.bgColors.length],
                text: members[i].name.initials(),
              ),
            ),
          ],
          if (isOverflow)
            Transform.translate(
              offset: Offset(-(limit * offset), 0),
              child: MemberAvatar(
                color: Theme.of(context).colorScheme.primaryContainer,
                text: '+${members.length - limit}',
                textColor: Theme.of(context).colorScheme.onPrimaryContainer,
                size: size,
              ),
            ),
        ],
      ),
    );
  }
}

class MemberAvatar extends StatelessWidget {
  const MemberAvatar({
    super.key,
    required this.color,
    required this.text,
    this.textColor,
    this.size = 40,
  });

  final Color color;
  final Color? textColor;
  final String text;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border:
            Border.all(color: Theme.of(context).colorScheme.surface, width: 2),
        color: color,
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: textColor ??
                (Theme.of(context).brightness == Brightness.dark
                    ? Colors.black
                    : null),
            fontWeight: FontWeight.w600),
      ),
    );
  }
}
