import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'entry_member_request.g.dart';

@JsonSerializable()
class EntryMemberRequest extends Equatable {
  const EntryMemberRequest({
    required this.id,
    this.role = 'viewer',
  });

  factory EntryMemberRequest.fromJson(Map<String, dynamic> json) =>
      _$EntryMemberRequestFromJson(json);

  Map<String, dynamic> toJson() => _$EntryMemberRequestToJson(this);

  @JsonKey(name: 'id')
  final int id;

  @JsonKey(name: 'role')
  final String role;

  @override
  List<Object?> get props => [id, role];
}
