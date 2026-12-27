class User {
  final String id;
  final String name;

  const User({required this.id, required this.name});

  @override
  bool operator ==(Object other) =>
      other is User && other.id == id && other.name == name;

  @override
  int get hashCode => Object.hash(id, name);
}
