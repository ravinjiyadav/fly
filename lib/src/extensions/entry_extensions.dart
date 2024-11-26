import 'package:taskit/src/data/constants/emoticon.dart';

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
}
