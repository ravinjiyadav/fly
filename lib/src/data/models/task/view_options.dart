import 'package:equatable/equatable.dart';
import 'package:taskit/src/data/constants/entry_group.dart';
import 'package:taskit/src/data/constants/sort_by.dart';
import 'package:taskit/src/data/constants/sort_order.dart';

class ViewOptions extends Equatable {
  final SortBy sortBy;
  final SortOrder sortOrder;
  final EntryGroup groupBy;

  const ViewOptions({
    this.groupBy = EntryGroup.none,
    this.sortBy = SortBy.taskAge,
    this.sortOrder = SortOrder.desc,
  });

  ViewOptions copyWith({
    SortBy? sortBy,
    SortOrder? sortOrder,
    EntryGroup? groupBy,
  }) {
    return ViewOptions(
      sortBy: sortBy ?? this.sortBy,
      sortOrder: sortOrder ?? this.sortOrder,
      groupBy: groupBy ?? this.groupBy,
    );
  }

  @override
  List<Object?> get props => [sortBy, sortOrder, groupBy];
}
