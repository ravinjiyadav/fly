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
}
