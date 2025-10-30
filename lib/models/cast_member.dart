class CastMember {
  final int id, order;
  final String name, character;
  final String? profilePath;

  CastMember({
    required this.id,
    required this.name,
    required this.character,
    required this.order,
    this.profilePath,
  });

  factory CastMember.fromJson(Map<String, dynamic> json) => CastMember(
    id: json['id'] ?? 0,
    name: json['name'] ?? '',
    profilePath: json['profile_path'],
    character: json['character'] ?? '',
    order: json['order'] ?? 0,
  );

  String get profileUrl => profilePath != null ? 'https://image.tmdb.org/t/p/w500$profilePath' : '';
}
