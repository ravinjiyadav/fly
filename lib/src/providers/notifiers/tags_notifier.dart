import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/data/models/tag/tag.dart';
import 'package:taskit/src/extensions/kt_extensions.dart';
import 'package:taskit/src/providers/box_providers.dart';

final tagsProvider =
    NotifierProvider<TagsNotifier, List<Tag>>(TagsNotifier.new);

class TagsNotifier extends Notifier<List<Tag>> {
  @override
  List<Tag> build() {
    final box = ref.read(tagBoxProvider);

    final tags = [
      Tag(id: 1, label: "UI/UX"),
      Tag(id: 2, label: "Backend"),
      Tag(id: 3, label: "Frontend"),
      Tag(id: 4, label: "Testing"),
      Tag(id: 5, label: "Research"),
    ];

    return [
      ...box.all(),
      ...tags,
    ];
  }

  Tag? byId(int? tagId) {
    if (tagId == null) {
      return null;
    }

    return state.firstWhereOrNull((e) => e.id == tagId);
  }

  void addTag(Tag tag) {
    state = [...state, tag];
  }

  void updateTag(int index, String newLabel) {
    final updatedTag = state[index].copyWith(label: newLabel);
    state = [
      for (int i = 0; i < state.length; i++)
        if (i == index) updatedTag else state[i]
    ];
  }

  void removeTag(int index) {
    state = [
      for (int i = 0; i < state.length; i++)
        if (i != index) state[i]
    ];
  }
}
