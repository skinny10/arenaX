class GameItem {
  final String id;
  final String name;
  final String iconUrl;

  GameItem({
    required this.id,
    required this.name,
    required this.iconUrl,
  });

  factory GameItem.fromJson(Map<String, dynamic> json) {
    return GameItem(
      id:      json['id'],
      name:    json['name'],
      iconUrl: json['iconUrl'],
    );
  }
}