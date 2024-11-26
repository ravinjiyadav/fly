import 'package:equatable/equatable.dart';

import '../../constants/member_role.dart';

class Member extends Equatable {
  final int id;
  final String name;
  final MemberRole role;

  const Member({
    required this.id,
    required this.name,
    this.role = MemberRole.viewer,
  });

  Member copyWith({
    int? id,
    String? name,
    MemberRole? role,
  }) {
    return Member(
      id: id ?? this.id,
      name: name ?? this.name,
      role: role ?? this.role,
    );
  }

  @override
  List<Object?> get props => [id, name, role];
}
