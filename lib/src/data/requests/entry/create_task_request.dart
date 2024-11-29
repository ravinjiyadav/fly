import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

import 'entry_member_request.dart';

part 'create_task_request.g.dart';

@JsonSerializable()
class CreateTaskRequest extends Equatable {
  const CreateTaskRequest({
    this.id,
    required this.title,
    this.description = '',
    this.emoticon = 'neutral',
    required this.dueDate,
    this.status = 'open',
    this.members = const [],
    this.haveUnreadEvent = false,
    this.tagId,
    this.followUp,
  });

  factory CreateTaskRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateTaskRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateTaskRequestToJson(this);

  @JsonKey(name: 'id')
  final int? id;

  @JsonKey(name: 'title')
  final String title;

  @JsonKey(name: 'description')
  final String description;

  @JsonKey(name: 'emoticon')
  final String emoticon;

  @JsonKey(name: 'dueDate')
  final DateTime dueDate;

  @JsonKey(name: 'members')
  final List<EntryMemberRequest> members;

  @JsonKey(name: 'status')
  final String status;

  @JsonKey(name: 'haveUnreadEvent')
  final bool haveUnreadEvent;

  @JsonKey(name: 'tagId')
  final int? tagId;

  @JsonKey(name: 'followUp')
  final FollowUpConditionRequest? followUp;

  @override
  List<Object?> get props => [
        followUp,
        tagId,
        id,
        title,
        description,
        emoticon,
        dueDate,
        members,
        status,
        haveUnreadEvent,
      ];
}

@JsonSerializable()
class FollowUpConditionRequest extends Equatable {
  const FollowUpConditionRequest({
    this.frequencyType = 'hour',
    this.everyDuration = 1,
    this.weekDays = const [],
    this.dates = const [],
  });

  factory FollowUpConditionRequest.fromJson(Map<String, dynamic> json) =>
      _$FollowUpConditionRequestFromJson(json);

  Map<String, dynamic> toJson() => _$FollowUpConditionRequestToJson(this);

  @JsonKey(name: 'frequencyType')
  final String frequencyType;

  @JsonKey(name: 'everyDuration')
  final int everyDuration;

  @JsonKey(name: 'weekDays')
  final List<int> weekDays;

  @JsonKey(name: 'dates')
  final List<int> dates;

  @override
  List<Object?> get props => [frequencyType, everyDuration, weekDays, dates];
}
