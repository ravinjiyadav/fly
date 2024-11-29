import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

import 'entry_member_request.dart';

part 'create_notice_request.g.dart';

@JsonSerializable()
class CreateNoticeRequest extends Equatable {
  const CreateNoticeRequest({
    this.id,
    required this.title,
    this.description = '',
    this.emoticon = 'neutral',
    required this.dueDate,
    this.status = 'open',
    this.members = const [],
    this.consentRequired = false,
    this.mandatoryAcceptance = false,
    this.positiveActionText = '',
    this.negativeActionText = '',
  });

  factory CreateNoticeRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateNoticeRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateNoticeRequestToJson(this);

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

  @JsonKey(name: 'consentRequired')
  final bool consentRequired;

  @JsonKey(name: 'mandatoryAcceptance')
  final bool mandatoryAcceptance;

  @JsonKey(name: 'positiveActionText')
  final String positiveActionText;

  @JsonKey(name: 'negativeActionText')
  final String negativeActionText;

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        emoticon,
        dueDate,
        members,
        status,
      ];
}
