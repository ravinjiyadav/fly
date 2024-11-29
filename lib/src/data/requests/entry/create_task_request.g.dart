// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_task_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateTaskRequest _$CreateTaskRequestFromJson(Map<String, dynamic> json) =>
    CreateTaskRequest(
      id: (json['id'] as num?)?.toInt(),
      title: json['title'] as String,
      description: json['description'] as String? ?? '',
      emoticon: json['emoticon'] as String? ?? 'neutral',
      dueDate: DateTime.parse(json['dueDate'] as String),
      status: json['status'] as String? ?? 'open',
      members: (json['members'] as List<dynamic>?)
              ?.map(
                  (e) => EntryMemberRequest.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      haveUnreadEvent: json['haveUnreadEvent'] as bool? ?? false,
      tagId: (json['tagId'] as num?)?.toInt(),
      followUp: json['followUp'] == null
          ? null
          : FollowUpConditionRequest.fromJson(
              json['followUp'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CreateTaskRequestToJson(CreateTaskRequest instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'emoticon': instance.emoticon,
      'dueDate': instance.dueDate.toIso8601String(),
      'members': instance.members,
      'status': instance.status,
      'haveUnreadEvent': instance.haveUnreadEvent,
      'tagId': instance.tagId,
      'followUp': instance.followUp,
    };

FollowUpConditionRequest _$FollowUpConditionRequestFromJson(
        Map<String, dynamic> json) =>
    FollowUpConditionRequest(
      frequencyType: json['frequencyType'] as String? ?? 'hour',
      everyDuration: (json['everyDuration'] as num?)?.toInt() ?? 1,
      weekDays: (json['weekDays'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [],
      dates: (json['dates'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [],
    );

Map<String, dynamic> _$FollowUpConditionRequestToJson(
        FollowUpConditionRequest instance) =>
    <String, dynamic>{
      'frequencyType': instance.frequencyType,
      'everyDuration': instance.everyDuration,
      'weekDays': instance.weekDays,
      'dates': instance.dates,
    };
