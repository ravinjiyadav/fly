import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/data/constants/screen_state.dart';
import 'package:taskit/src/data/requests/entry/create_notice_request.dart';
import 'package:taskit/src/data/requests/entry/create_task_request.dart';
import 'package:taskit/src/data/source/network/api/entry_api.dart';
import 'package:taskit/src/logger/dc_logger.dart';
import 'package:taskit/src/providers/repo_providers.dart';
import 'package:taskit/src/ui/view_model.dart';

final createEntryScreenVm = Provider.autoDispose((ref) {
  return CreateEntryScreenVm(
    ref: ref,
    repository: ref.read(entryRepoProvider),
  );
});

class CreateEntryScreenVm extends ViewModel {
  CreateEntryScreenVm({
    required this.ref,
    required this.repository,
  });

  final EntryApi repository;
  final Ref ref;

  Future<void> createTask({
    required CreateTaskRequest request,
    required ValueChanged<String> onCreated,
    required ValueChanged<String> onError,
  }) async {
    uiState = ScreenState.apiProgress;

    await repository.createTask(request: request).then((v) {
      onCreated.call('Task created!');
    }).onError((error, stackTrace) {
      logE(
        'Failed to create task: $error',
        error: error,
        stackTrace: stackTrace,
      );
    }).whenComplete(() {
      uiState = ScreenState.content;
    });
  }

  Future<void> createNotice({
    required CreateNoticeRequest request,
    required ValueChanged<String> onCreated,
    required ValueChanged<String> onError,
  }) async {
    uiState = ScreenState.apiProgress;

    await repository.createNotice(request: request).then((v) {
      onCreated.call('Notice created!');
    }).onError((error, stackTrace) {
      logE(
        'Failed to create task: $error',
        error: error,
        stackTrace: stackTrace,
      );
    }).whenComplete(() {
      uiState = ScreenState.content;
    });
  }
}
