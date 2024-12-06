import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:taskit/src/data/constants/emoticon.dart';
import 'package:taskit/src/data/constants/entry_status.dart';
import 'package:taskit/src/data/constants/frequency_type.dart';
import 'package:taskit/src/data/constants/member_role.dart';

extension StringExtensions on String {
  Color? parseColor() {
    return toColor;
  }

  /// Returns the first 1 or 2 characters of the string.
  /// If the string is empty, it returns an empty string.
  /// If the string has only 1 character, it returns that character.
  String initials([int count = 2]) {
    if (isEmpty) return '';
    return substring(0, length < count ? length : count);
  }

  FrequencyType toFrequencyType() {
    return FrequencyType.values.firstWhere(
      (e) => e.name == this,
      orElse: () => FrequencyType.hour,
    );
  }

  Emoticon toEmoticon() {
    return Emoticon.values.firstWhere(
      (e) => e.name == this,
      orElse: () => Emoticon.neutral,
    );
  }

  EntryStatus toEntryStatus() {
    return EntryStatus.values.firstWhere(
      (e) => e.name == this,
      orElse: () => EntryStatus.open,
    );
  }

  MemberRole toMemberRole() {
    return MemberRole.values.firstWhere(
      (e) => e.name == this,
      orElse: () => MemberRole.viewer,
    );
  }
}
