import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/data/constants/entry_group.dart';
import 'package:taskit/src/data/constants/sort_by.dart';
import 'package:taskit/src/data/constants/sort_order.dart';
import 'package:taskit/src/data/models/task/view_options.dart';

final viewOptionsProvider =
    NotifierProvider<ViewOptionsNotifier, ViewOptions>(ViewOptionsNotifier.new);

class ViewOptionsNotifier extends Notifier<ViewOptions> {
  @override
  ViewOptions build() {
    return const ViewOptions();
  }

  set groupBy(EntryGroup option) => state = state.copyWith(groupBy: option);

  set sortOrder(SortOrder option) => state = state.copyWith(sortOrder: option);

  set sortBy(SortBy option) => state = state.copyWith(sortBy: option);

  void onOpenTaskTap() {
    state = state.copyWith(
      sortBy: SortBy.taskAge,
      sortOrder:
          state.sortOrder == SortOrder.asc ? SortOrder.desc : SortOrder.asc,
    );
  }
}
