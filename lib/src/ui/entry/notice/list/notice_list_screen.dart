import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:taskit/src/branding/widgets/fly_list_divider.dart';
import 'package:taskit/src/data/models/task/notice.dart';
import 'package:taskit/src/providers/notifiers/notices_notifier.dart';
import 'package:taskit/src/router/route_paths.dart';
import 'package:taskit/src/ui/base_consumer_state.dart';
import 'package:taskit/src/ui/entry/notice/list/notice_list_screen_vm.dart';
import 'package:taskit/src/widgets/search_filter_bar.dart';

import 'notice_list_tile.dart';

class NoticeListScreen extends ConsumerStatefulWidget {
  const NoticeListScreen({super.key});

  @override
  ConsumerState<NoticeListScreen> createState() => _NoticeListScreenState();
}

class _NoticeListScreenState
    extends BaseConsumerState<NoticeListScreen, NoticeListScreenVm> {
  @override
  Widget build(BuildContext context) {
    List<Notice> notices = ref.watch(noticesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notices'),
      ),
      body: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: SearchFilterBar.notice()),
          SliverList.separated(
            separatorBuilder: (context, index) => const FlyListDivider(),
            itemBuilder: (context, index) {
              final notice = notices[index];

              return NoticeListTile(
                notice: notice,
                onTap: () {
                  context.pushNamed(RoutePath.noticeDetail, extra: notice);
                },
              );
            },
            itemCount: notices.length,
          ),
        ],
      ),
    );
  }

  @override
  NoticeListScreenVm createViewModel() => ref.read(noticeListScreenVm);
}
