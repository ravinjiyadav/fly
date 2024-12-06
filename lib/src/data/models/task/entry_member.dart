import 'package:equatable/equatable.dart';

import '../../constants/task_role.dart';

class EntryMember extends Equatable {
  final int id;
  final String name;
  final TaskRole role;

  const EntryMember({
    required this.id,
    required this.name,
    this.role = TaskRole.viewer,
  });

  EntryMember copyWith({
    int? id,
    String? name,
    TaskRole? role,
  }) {
    return EntryMember(
      id: id ?? this.id,
      name: name ?? this.name,
      role: role ?? this.role,
    );
  }

  @override
  List<Object?> get props => [id, name, role];
}
