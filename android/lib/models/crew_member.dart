class CrewMember {
  final int id;
  final String name;
  final String? profilePath;
  final String job;
  final String department;

  CrewMember({
    required this.id,
    required this.name,
    this.profilePath,
    required this.job,
    required this.department,
  });

  factory CrewMember.fromJson(Map<String, dynamic> json) {
    return CrewMember(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      profilePath: json['profile_path'],
      job: json['job'] ?? '',
      department: json['department'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'profile_path': profilePath,
      'job': job,
      'department': department,
    };
  }

  String get profileUrl => profilePath != null
      ? 'https://image.tmdb.org/t/p/w500$profilePath'
      : '';
}