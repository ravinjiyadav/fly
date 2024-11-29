import 'package:taskit/src/data/requests/entry/create_notice_request.dart';
import 'package:taskit/src/data/requests/entry/create_task_request.dart';

abstract class EntryApi {
  Future<void> createTask({required CreateTaskRequest request});

  Future<void> createNotice({required CreateNoticeRequest request});
}
