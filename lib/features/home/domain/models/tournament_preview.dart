class TournamentPreview {
  final String id;
  final String name;
  final String game;
  final String status;
  final int currentTeams;
  final int maxTeams;
  final String imageUrl;

  TournamentPreview({
    required this.id,
    required this.name,
    required this.game,
    required this.status,
    required this.currentTeams,
    required this.maxTeams,
    required this.imageUrl,
  });

  factory TournamentPreview.fromJson(Map<String, dynamic> json) {
    return TournamentPreview(
      id:           json['id'],
      name:         json['name'],
      game:         json['game'],
      status:       json['status'],
      currentTeams: json['currentTeams'],
      maxTeams:     json['maxTeams'],
      imageUrl:     json['imageUrl'],
    );
  }
}