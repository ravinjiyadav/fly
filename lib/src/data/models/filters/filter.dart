import 'package:equatable/equatable.dart';
import 'package:taskit/src/data/constants/emoticon.dart';
import 'package:taskit/src/data/models/tag/tag.dart';
import 'package:taskit/src/data/models/task/entry_member.dart';

class Filter extends Equatable {
  final FilterOption<Emoticon> emoticon;
  final FilterOption<Tag> tag;
  final FilterOption<EntryMember> member;

  const Filter({
    this.emoticon = const FilterOption(),
    this.tag = const FilterOption(),
    this.member = const FilterOption(),
  });

  Filter copyWith({
    FilterOption<Emoticon>? emoticon,
    FilterOption<Tag>? tag,
    FilterOption<EntryMember>? member,
  }) {
    return Filter(
      emoticon: emoticon ?? this.emoticon,
      tag: tag ?? this.tag,
      member: member ?? this.member,
    );
  }

  @override
  List<Object?> get props => [emoticon, tag, member];
}

class FilterOption<T> extends Equatable {
  final bool include;
  final List<T> options;

  const FilterOption({
    this.include = true,
    this.options = const [],
  });

  FilterOption<T> copyWith({
    bool? include,
    List<T>? options,
  }) {
    return FilterOption<T>(
      include: include ?? this.include,
      options: options ?? this.options,
    );
  }

  @override
  List<Object?> get props => [include, options];
}
