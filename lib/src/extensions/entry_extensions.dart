import 'package:flutter/cupertino.dart';
import 'package:taskit/src/branding/app_icons.dart';
import 'package:taskit/src/data/constants/emoticon.dart';
import 'package:taskit/src/data/constants/entry_group.dart';
import 'package:taskit/src/data/models/member/member.dart';
import 'package:taskit/src/data/models/task/entry_member.dart';

extension EmoticonsExtensions on Emoticon {
  String toEmoji() {
    return switch (this) {
      Emoticon.neutral => '😐',
      Emoticon.happy => '🙂',
      Emoticon.anger => '😡',
      Emoticon.like => '👍',
      Emoticon.dislike => '👎',
    };
  }

  IconData toIcon() {
    return switch (this) {
      Emoticon.neutral => AppIcons.neutral,
      Emoticon.happy => AppIcons.happy,
      Emoticon.anger => AppIcons.anger,
      Emoticon.like => AppIcons.like,
      Emoticon.dislike => AppIcons.dislike,
    };
  }
}

extension EntryGroupX on EntryGroup {
  IconData toIconData() {
    return switch (this) {
      EntryGroup.tag => AppIcons.tag,
      EntryGroup.emoticons => AppIcons.emoticon,
      EntryGroup.assignee => AppIcons.assignee,
      _ => AppIcons.none,
    };
  }
}

extension MemberX on Member {
  EntryMember toEntryMember() {
    return EntryMember(id: id, name: name);
  }
}
