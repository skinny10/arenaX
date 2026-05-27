class TeamPreview {
  final String id;
  final String name;
  final String role;
  final int memberCount;
  final String logoUrl;

  TeamPreview({
    required this.id,
    required this.name,
    required this.role,
    required this.memberCount,
    required this.logoUrl,
  });

  factory TeamPreview.fromJson(Map<String, dynamic> json) {
    return TeamPreview(
      id:          json['id'],
      name:        json['name'],
      role:        json['role'],
      memberCount: json['memberCount'],
      logoUrl:     json['logoUrl'],
    );
  }
}