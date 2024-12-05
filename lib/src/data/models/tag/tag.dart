import 'package:equatable/equatable.dart';

class Tag extends Equatable{
  final int id;
  final String color;
  final String label;

  const Tag({
    required this.id,
    required this.label,
    this.color = '#FF5252',
  });

  @override
  List<Object?> get props => [id,color,label];

  Tag copyWith({
    int? id,
    String? label,
  }) {
    return Tag(
      id: id ?? this.id,
      label: label ?? this.label,
    );
  }
}
