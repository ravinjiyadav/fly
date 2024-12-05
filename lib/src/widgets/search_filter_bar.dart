import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:taskit/src/data/constants/content_scope.dart';
import 'package:taskit/src/providers/notifiers/search_keyword_notifier.dart';
import 'package:taskit/src/ui/landing_page/widget/filter_grouping_icon.dart';

class SearchFilterBar extends ConsumerStatefulWidget {
  const SearchFilterBar({
    super.key,
  }) : scope = ContentScope.task;

  const SearchFilterBar.notice({
    super.key,
  }) : scope = ContentScope.notice;

  const SearchFilterBar.closedTask({
    super.key,
  }) : scope = ContentScope.closedTask;

  final ContentScope scope;

  @override
  ConsumerState<SearchFilterBar> createState() => _SearchFilterBarState();
}

class _SearchFilterBarState extends ConsumerState<SearchFilterBar> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController()
      ..addListener(() {
        ref
            .read(searchKeywordProvider(widget.scope).notifier)
            .updateKeyword(_searchController.text);
      });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 8),
      child: Row(
        children: [
          Expanded(
            child: CupertinoSearchTextField(
              controller: _searchController,
              placeholder: 'Search By Task name, content, etc.',
            ),
          ),
          const Gap(8),
          FilterGroupingIcon(scope: widget.scope),
        ],
      ),
    );
  }
}
