class Organization {
  final int id;
  final String name;
  final bool selected;

  Organization({
    required this.id,
    required this.name,
    this.selected=false,
  });
}
