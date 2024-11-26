import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:taskit/src/branding/app_icons.dart';
import 'package:taskit/src/data/models/notice/notice.dart';
import 'package:taskit/src/extensions/entry_extensions.dart';
import 'package:timeago/timeago.dart' as timeago;

class NoticeDetailScreen extends StatefulWidget {
  const NoticeDetailScreen({
    super.key,
    required this.notice,
  });

  final Notice notice;

  @override
  State<NoticeDetailScreen> createState() => _NoticeDetailScreenState();
}

class _NoticeDetailScreenState extends State<NoticeDetailScreen> {
  late Notice notice;

  @override
  void initState() {
    super.initState();
    notice = widget.notice;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: InkWell(
          onTap: () {
            // Navigator.of(context).push(MaterialPageRoute(builder: (_) {
            //   return TaskCreateScreen(notice: notice);
            // }));
          },
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  notice.emoticon.toEmoji(),
                  style: TextStyle(
                    fontSize: Theme.of(context).textTheme.titleLarge?.fontSize,
                  ),
                ),
              ),
              Gap(4),
              Flexible(child: Text(widget.notice.title)),
            ],
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              AppIcons.info,
              size: 24,
            ),
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 16),
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainer),
              child: Text(notice.description),
            ),
          ),
          if (notice.consentRequired) ...[
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextButton.icon(
                          onPressed: () {},
                          icon: Icon(
                            LucideIcons.check,
                            size: 20,
                          ),
                          label: Text('I Agree')),
                      if (!notice.mandatoryAcceptance)
                        TextButton.icon(
                          onPressed: () {},
                          icon: Icon(
                            Icons.clear,
                            size: 20,
                            color: Colors.redAccent,
                          ),
                          label: Text(
                            'Decline',
                            style: TextStyle(
                              color: Colors.redAccent,
                            ),
                          ),
                        ),
                    ],
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surfaceContainer,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.help,
                          size: 16,
                        ),
                        Gap(8),
                        Flexible(
                          child: Text(
                            'Use AI Need action before ${timeago.format(notice.dueDate, allowFromNow: true)}',
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
          SliverList.builder(
            itemBuilder: (context, index) {
              final member = notice.members[index];

              return ListTile(
                dense: true,
                title: Text(member.name),
                trailing: Text(
                  notice.consentRequired ? 'Accepted' : 'Viewed',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.green,
                      ),
                ),
              );
            },
            itemCount: notice.members.length,
          ),
        ],
      ),
    );
  }
}
