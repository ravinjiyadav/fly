// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_error.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiError _$ApiErrorFromJson(Map<String, dynamic> json) => ApiError(
      issues: (json['error'] as List<dynamic>?)
              ?.map((e) => Issue.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$ApiErrorToJson(ApiError instance) => <String, dynamic>{
      'error': instance.issues,
    };

Issue _$IssueFromJson(Map<String, dynamic> json) => Issue(
      code: json['code'] as String,
      message: json['message'] as String,
      path: json['path'] as String? ?? '',
    );

Map<String, dynamic> _$IssueToJson(Issue instance) => <String, dynamic>{
      'code': instance.code,
      'message': instance.message,
      'path': instance.path,
    };
