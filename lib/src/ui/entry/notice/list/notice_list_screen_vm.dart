import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/ui/view_model.dart';

final noticeListScreenVm = Provider.autoDispose((ref) {
  return NoticeListScreenVm(ref: ref);
});

class NoticeListScreenVm extends ViewModel {
  final Ref ref;

  NoticeListScreenVm({required this.ref});
}
