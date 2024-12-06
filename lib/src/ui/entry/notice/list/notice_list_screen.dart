import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sticky_header/flutter_sticky_header.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:taskit/src/branding/widgets/fly_list_divider.dart';
import 'package:taskit/src/data/constants/entry_group.dart';
import 'package:taskit/src/data/models/task/notice.dart';
import 'package:taskit/src/providers/entry_providers.dart';
import 'package:taskit/src/router/route_paths.dart';
import 'package:taskit/src/ui/base_consumer_state.dart';
import 'package:taskit/src/ui/entry/notice/list/notice_list_screen_vm.dart';
import 'package:taskit/src/ui/landing_page/widget/task_header_view.dart';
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
    final groupedNotices = ref.watch(groupedNoticesProvider);
    final haveNoneGrouping = groupedNotices.length == 1 &&
        groupedNotices.entries.first.key == EntryGroup.none;

    final entries = groupedNotices.entries.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notices'),
      ),
      body: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: SearchFilterBar.notice()),
          if (haveNoneGrouping) ...[
            _NoticeSliverList(notices: groupedNotices.entries.first.value)
          ] else
            ...List.generate(
              entries.length,
              (int index) {
                return SliverStickyHeader.builder(
                  builder: (context, state) => TaskHeaderView(
                    state: state,
                    header: entries[index].key,
                  ),
                  sliver: _NoticeSliverList(notices: entries[index].value),
                );
              },
            ),
          const SliverGap(kToolbarHeight),
        ],
      ),
    );
  }

  @override
  NoticeListScreenVm createViewModel() => ref.read(noticeListScreenVm);
}

class _NoticeSliverList extends StatelessWidget {
  const _NoticeSliverList({
    required this.notices,
  });

  final List<Notice> notices;

  @override
  Widget build(BuildContext context) {
    return SliverList.separated(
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
    );
  }
}
