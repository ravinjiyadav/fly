import 'package:equatable/equatable.dart';
import 'package:taskit/src/data/constants/emoticon.dart';
import 'package:taskit/src/data/models/member/member.dart';

import '../tag/tag.dart';

class EntryHeader extends Equatable {
  final Tag? tag;
  final Member? member;
  final Emoticon emoticon;

  const EntryHeader({
    this.tag,
    this.member,
    this.emoticon = Emoticon.neutral,
  });

  @override
  List<Object?> get props => [tag, member, emoticon];
}
