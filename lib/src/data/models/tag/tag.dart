class Tag {
  final int id;
  final String color;
  final String label;

  const Tag({
    required this.id,
    required this.label,
    this.color = '#FF5252',
  });
}
