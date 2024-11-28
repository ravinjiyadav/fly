import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/data/models/task/draft_entry.dart';

final draftEntryProvider =
    NotifierProvider<DraftEntryNotifier, DraftEntry>(DraftEntryNotifier.new);

class DraftEntryNotifier extends Notifier<DraftEntry> {
  @override
  DraftEntry build() {
    return DraftEntry(
      id: DateTime.now().millisecondsSinceEpoch,
      createdDate: DateTime.now(),
      dueDate: DateTime.now(),
    );
  }
}
