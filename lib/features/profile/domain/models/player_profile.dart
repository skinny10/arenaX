class PlayerProfile {
  final String       id;
  final String       username;
  final String       email;
  final String       nickname;
  final String       bio;
  final int          age;
  final List<String> favoriteGames;
  final String       platform;
  final String       avatarUrl;

  PlayerProfile({
    required this.id,
    required this.username,
    required this.email,
    required this.nickname,
    required this.bio,
    required this.age,
    required this.favoriteGames,
    required this.platform,
    required this.avatarUrl,
  });

  factory PlayerProfile.fromJson(Map<String, dynamic> json) {
    return PlayerProfile(
      id:            json['_id']       ?? '',
      username:      json['username']  ?? '',
      email:         json['email']     ?? '',
      nickname:      json['nickname']  ?? '',
      bio:           json['bio']       ?? '',
      age:           json['age']       ?? 0,
      favoriteGames: List<String>.from(json['favoriteGames'] ?? []),
      platform:      json['platform']  ?? 'PC',
      avatarUrl:     json['avatarUrl'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'nickname':      nickname,
        'bio':           bio,
        'age':           age,
        'favoriteGames': favoriteGames,
        'platform':      platform,
        'avatarUrl':     avatarUrl,
      };
}