import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:taskit/src/branding/app_icons.dart';
import 'package:taskit/src/branding/spacings.dart';
import 'package:taskit/src/data/models/notice/notice.dart';
import 'package:taskit/src/extensions/entry_extensions.dart';
import 'package:taskit/src/router/route_paths.dart';
import 'package:taskit/src/ui/entry/notice/detail/notice_information_sheet.dart';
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
        actions: [
          IconButton(
            onPressed: () {
              showCupertinoModalBottomSheet(
                context: context,
                builder: (_) {
                  return NoticeInformationSheet(notice: notice);
                },
              );
            },
            icon: const Icon(AppIcons.info, size: 24),
          ),
        ],
      ),
      body: Center(
        child: ListView(
          shrinkWrap: true,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  notice.emoticon.toEmoji(),
                  style: const TextStyle(fontSize: 48),
                ),
                InkWell(
                  onTap: () {
                    context.pushNamed(RoutePath.createEntry, extra: notice);
                  },
                  child: Text(
                    widget.notice.title,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
                Gap(context.medH),
                Text(
                  notice.description,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
            // if (notice.consentRequired) ...[
            //   Gap(context.xlH),
            //   Row(
            //     mainAxisAlignment: MainAxisAlignment.center,
            //     children: [
            //       TextButton.icon(
            //           onPressed: () {},
            //           icon: const Icon(
            //             LucideIcons.check,
            //             size: 20,
            //           ),
            //           label: const Text('I Agree')),
            //       if (!notice.mandatoryAcceptance)
            //         TextButton.icon(
            //           onPressed: () {},
            //           icon: const Icon(
            //             Icons.clear,
            //             size: 20,
            //             color: Colors.redAccent,
            //           ),
            //           label: const Text(
            //             'Decline',
            //             style: TextStyle(
            //               color: Colors.redAccent,
            //             ),
            //           ),
            //         ),
            //     ],
            //   ),
            // ],
            Gap(context.xlH),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainer,
                  borderRadius: BorderRadius.circular(context.r(4))),
              child: Row(
                children: [
                  const Icon(
                    Icons.help,
                    size: 16,
                  ),
                  const Gap(8),
                  Flexible(
                    child: Text(
                      'Use AI Need action before ${timeago.format(notice.dueDate, allowFromNow: true)} 3 have Accepted out of 5',
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                  ),
                ],
              ),
            ),
            Gap(context.bottomGap * 2),
          ],
        ),
      ),
      bottomNavigationBar: notice.consentRequired
          ? SafeArea(
              child: Padding(
                padding: EdgeInsets.only(
                  bottom: context.bottomGap,
                  left: context.lgW,
                  right: context.lgW,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                          minimumSize: const Size.fromHeight(48)),
                      onPressed: () {},
                      icon: const Icon(
                        LucideIcons.check,
                        size: 20,
                      ),
                      label: const Text('I Agree'),
                    ),
                    if (!notice.mandatoryAcceptance) ...[
                      Gap(context.medH),
                      TextButton.icon(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.clear,
                          size: 20,
                          color: Colors.redAccent,
                        ),
                        label: const Text(
                          'Decline',
                          style: TextStyle(
                            color: Colors.redAccent,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            )
          : null,
    );
  }

  void _showInfoSheet() {
    showCupertinoModalBottomSheet(
      context: context,
      builder: (_) {
        return NoticeInformationSheet(notice: notice);
      },
    );
  }
}
