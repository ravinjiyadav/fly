import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/data/constants/entry_group.dart';

final groupingProvider = StateProvider<EntryGroup>((ref) {
  return EntryGroup.none;
});
