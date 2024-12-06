import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/data/models/task/entry_member.dart';
import 'package:taskit/src/data/models/task/follow_up_frequency.dart';
import 'package:taskit/src/data/models/task/notice.dart';
import 'package:taskit/src/data/models/task/task.dart';
import 'package:taskit/src/data/requests/entry/create_notice_request.dart';
import 'package:taskit/src/data/requests/entry/create_task_request.dart';
import 'package:taskit/src/data/source/network/api/entry_api.dart';
import 'package:taskit/src/extensions/string_extensions.dart';
import 'package:taskit/src/providers/notifiers/members_notifier.dart';
import 'package:taskit/src/providers/notifiers/notices_notifier.dart';
import 'package:taskit/src/providers/notifiers/tags_notifier.dart';
import 'package:taskit/src/providers/notifiers/tasks_notifier.dart';
import 'package:taskit/src/utils/id_generator.dart';

import '../client/app_config_service.dart';
import '../client/http_service.dart';

class EntryRepository implements EntryApi {
  EntryRepository({
    required this.httpService,
    required this.appConfigService,
    required this.ref,
  });

  final HttpService httpService;
  final AppConfigService appConfigService;
  final Ref ref;

  @override
  Future<void> createNotice({required CreateNoticeRequest request}) {
    final membersNotifier = ref.read(membersProvider.notifier);
    List<EntryMember> members = [];

    for (final member in request.members) {
      final name = membersNotifier.memberName(member.id);
      members.add(EntryMember(
        id: member.id,
        name: name,
        role: member.role.toMemberRole(),
      ));
    }

    final notice = Notice(
      id: request.id ?? IdGenerator.id(),
      emoticon: request.emoticon.toEmoticon(),
      title: request.title,
      description: request.description,
      createdDate: DateTime.now(),
      dueDate: request.dueDate,
      members: members,
      status: request.status.toEntryStatus(),
      consentRequired: request.consentRequired,
      mandatoryAcceptance: request.mandatoryAcceptance,
      positiveActionText: request.positiveActionText,
      negativeActionText: request.negativeActionText,
    );

    ref.read(noticesProvider.notifier).addNotice(notice);
    return Future.value();
  }

  @override
  Future<void> createTask({required CreateTaskRequest request}) {
    final followUp = FollowUpFrequency(
        type: request.followUp!.frequencyType.toFrequencyType());

    final membersNotifier = ref.read(membersProvider.notifier);
    List<EntryMember> members = [];

    for (final member in request.members) {
      final name = membersNotifier.memberName(member.id);
      members.add(EntryMember(
        id: member.id,
        name: name,
        role: member.role.toMemberRole(),
      ));
    }

    final tag = ref.read(tagsProvider.notifier).byId(request.tagId);

    final searchIndex = [
      request.title.toLowerCase(),
      request.description.toLowerCase(),
      if (tag != null) tag.label.toLowerCase(),
      request.emoticon.toLowerCase(),
      ...members.map((m) => m.name.toLowerCase()),
    ].join(' ');

    final task = Task(
      id: request.id ?? IdGenerator.id(),
      emoticon: request.emoticon.toEmoticon(),
      title: request.title,
      description: request.description,
      createdDate: DateTime.now(),
      dueDate: request.dueDate,
      followUp: followUp,
      tag: ref.read(tagsProvider.notifier).byId(request.tagId),
      members: members,
      status: request.status.toEntryStatus(),
      searchIndex: searchIndex,
    );

    ref.read(tasksProvider.notifier).addTask(task);

    return Future.value();
  }
}
