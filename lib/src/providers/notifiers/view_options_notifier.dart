import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/data/constants/content_scope.dart';
import 'package:taskit/src/data/constants/emoticon.dart';
import 'package:taskit/src/data/constants/entry_group.dart';
import 'package:taskit/src/data/constants/sort_by.dart';
import 'package:taskit/src/data/constants/sort_order.dart';
import 'package:taskit/src/data/models/filters/filter.dart';
import 'package:taskit/src/data/models/filters/view_options.dart';
import 'package:taskit/src/data/models/tag/tag.dart';
import 'package:taskit/src/data/models/task/entry_member.dart';

final viewOptionsProvider = NotifierProvider.autoDispose
    .family<ViewOptionsNotifier, ViewOptions, ContentScope>(
        ViewOptionsNotifier.new);

class ViewOptionsNotifier
    extends AutoDisposeFamilyNotifier<ViewOptions, ContentScope> {
  @override
  ViewOptions build(ContentScope arg) {
    return const ViewOptions();
  }

  set groupBy(EntryGroup option) => state = state.copyWith(groupBy: option);

  set sortOrder(SortOrder option) => state = state.copyWith(sortOrder: option);

  set sortBy(SortBy option) => state = state.copyWith(sortBy: option);

  set filter(Filter filter) => state = state.copyWith(filter: filter);

  void onOpenTaskTap() {
    state = state.copyWith(
      sortBy: SortBy.taskAge,
      sortOrder:
          state.sortOrder == SortOrder.asc ? SortOrder.desc : SortOrder.asc,
    );
  }

  void updateEmoticon(Emoticon emoticon) {
    FilterOption<Emoticon> filterOption = state.filter.emoticon;
    List<Emoticon> list = List.from(filterOption.options);
    final exists = list.contains(emoticon);

    if (exists) {
      list.remove(emoticon);
    } else {
      list.add(emoticon);
    }

    final filter = state.filter
        .copyWith(emoticon: state.filter.emoticon.copyWith(options: list));

    state = state.copyWith(filter: filter);
  }

  void updateTags(Tag tag) {
    FilterOption<Tag> filterOption = state.filter.tag;
    List<Tag> list = List.from(filterOption.options);

    final exists = list.contains(tag);

    if (exists) {
      list.remove(tag);
    } else {
      list.add(tag);
    }

    final filter = state.filter.copyWith(
      tag: state.filter.tag.copyWith(options: list),
    );

    state = state.copyWith(filter: filter);
  }

  void updateMembers(List<EntryMember> members) {
    final filter = state.filter.copyWith(
      member: state.filter.member.copyWith(options: members),
    );

    state = state.copyWith(filter: filter);
  }

  void updateMember(EntryMember member) {
    FilterOption<EntryMember> filterOption = state.filter.member;
    List<EntryMember> list = List.from(filterOption.options);

    final exists = list.contains(member);

    if (exists) {
      list.remove(member);
    } else {
      list.add(member);
    }

    final filter = state.filter.copyWith(
      member: state.filter.member.copyWith(options: list),
    );

    state = state.copyWith(filter: filter);
  }

  void reset() {
    state = state.copyWith(
      filter: const Filter(),
    );
  }
}
