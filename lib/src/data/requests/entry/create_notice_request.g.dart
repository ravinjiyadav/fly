// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_notice_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateNoticeRequest _$CreateNoticeRequestFromJson(Map<String, dynamic> json) =>
    CreateNoticeRequest(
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
      consentRequired: json['consentRequired'] as bool? ?? false,
      mandatoryAcceptance: json['mandatoryAcceptance'] as bool? ?? false,
      positiveActionText: json['positiveActionText'] as String? ?? '',
      negativeActionText: json['negativeActionText'] as String? ?? '',
    );

Map<String, dynamic> _$CreateNoticeRequestToJson(
        CreateNoticeRequest instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'emoticon': instance.emoticon,
      'dueDate': instance.dueDate.toIso8601String(),
      'members': instance.members,
      'status': instance.status,
      'consentRequired': instance.consentRequired,
      'mandatoryAcceptance': instance.mandatoryAcceptance,
      'positiveActionText': instance.positiveActionText,
      'negativeActionText': instance.negativeActionText,
    };
