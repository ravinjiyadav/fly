import 'package:taskit/src/data/models/member/member.dart';
import 'package:taskit/src/data/models/notice/notice.dart';
import 'package:taskit/src/data/models/task/task.dart';

class IdExtractorManager {
  const IdExtractorManager._();

  static int parseId(dynamic value) {
    return switch (value) {
      Member _ => value.id,
      Notice _ => value.id,
      Task _ => value.id,
      _ => throw Exception(
          'Id Extract manager not updated for ${value.runtimeType} ',
        ),
    };
  }
}
