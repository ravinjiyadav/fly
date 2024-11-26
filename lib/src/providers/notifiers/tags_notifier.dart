import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/data/models/tag/tag.dart';
import 'package:taskit/src/providers/box_providers.dart';

final tagsProvider =
    NotifierProvider<TagsNotifier, List<Tag>>(TagsNotifier.new);

class TagsNotifier extends Notifier<List<Tag>> {
  @override
  List<Tag> build() {
    final box = ref.read(tagBoxProvider);

    final tags = [];

    return [
      ...box.all(),
      ...tags,
    ];
  }
}
