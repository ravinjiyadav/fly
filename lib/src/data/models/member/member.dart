import 'package:equatable/equatable.dart';

import '../../constants/task_role.dart';

class Member extends Equatable {
  final int id;
  final String name;
  final TaskRole role;

  const Member({
    required this.id,
    required this.name,
    this.role = TaskRole.viewer,
  });

  Member copyWith({
    int? id,
    String? name,
    TaskRole? role,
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
