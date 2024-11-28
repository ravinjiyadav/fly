import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/ui/view_model.dart';

class CreateEntryScreenVm extends ViewModel {}

final createEntryScreenVm = Provider.autoDispose((ref) {
  return CreateEntryScreenVm();
});
