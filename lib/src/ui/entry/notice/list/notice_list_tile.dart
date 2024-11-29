import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:taskit/src/data/models/task/notice.dart';
import 'package:taskit/src/extensions/entry_extensions.dart';
import 'package:taskit/src/widgets/expression_icon.dart';
import 'package:taskit/src/widgets/time_ago_widget.dart';
import 'package:timeago/timeago.dart' as timeago;

class NoticeListTile extends StatelessWidget {
  const NoticeListTile({
    super.key,
    required this.notice,
    required this.onTap,
  });

  final Notice notice;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12),
      leading: ExpressionIcon(
        bgColor: Colors.white,
        emoji: notice.emoticon.toEmoji(),
        initial: '',
        followUpCount: 0,
        size: 48,
        onTap: () {},
      ),
      horizontalTitleGap: 6,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            notice.title,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (!notice.haveUnreadEvent)
                Container(
                  width: 16,
                  height: 6,
                  decoration: const BoxDecoration(
                      color: Colors.blue, shape: BoxShape.circle),
                ),
              TimeAgoWidget(
                dateTime:notice.createdDate,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: !notice.haveUnreadEvent ? Colors.blue : null),
              ),
            ],
          ),
        ],
      ),
      subtitle: Row(
        children: [
          Expanded(
            child: Text(
              notice.description,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          const Gap(4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Icon(LucideIcons.calendarClock, size: 20),
              Gap(4),
              Text(timeago.format(notice.dueDate, allowFromNow: true)),
            ],
          ),
        ],
      ),
    );
  }
}
