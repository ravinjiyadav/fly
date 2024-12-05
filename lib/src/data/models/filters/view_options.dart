import 'package:equatable/equatable.dart';
import 'package:taskit/src/data/constants/entry_group.dart';
import 'package:taskit/src/data/constants/sort_by.dart';
import 'package:taskit/src/data/constants/sort_order.dart';

import 'filter.dart';

class ViewOptions extends Equatable {
  final SortBy sortBy;
  final SortOrder sortOrder;
  final EntryGroup groupBy;
  final Filter filter;

  const ViewOptions({
    this.groupBy = EntryGroup.none,
    this.sortBy = SortBy.taskAge,
    this.sortOrder = SortOrder.desc,
    this.filter = const Filter(),
  });

  ViewOptions copyWith({
    SortBy? sortBy,
    SortOrder? sortOrder,
    EntryGroup? groupBy,
    Filter? filter,
  }) {
    return ViewOptions(
      sortBy: sortBy ?? this.sortBy,
      sortOrder: sortOrder ?? this.sortOrder,
      groupBy: groupBy ?? this.groupBy,
      filter: filter ?? this.filter,
    );
  }

  @override
  List<Object?> get props => [sortBy, sortOrder, groupBy, filter];
}
