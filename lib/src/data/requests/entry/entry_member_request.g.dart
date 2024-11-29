// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'entry_member_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EntryMemberRequest _$EntryMemberRequestFromJson(Map<String, dynamic> json) =>
    EntryMemberRequest(
      id: (json['id'] as num).toInt(),
      role: json['role'] as String? ?? 'viewer',
    );

Map<String, dynamic> _$EntryMemberRequestToJson(EntryMemberRequest instance) =>
    <String, dynamic>{
      'id': instance.id,
      'role': instance.role,
    };
