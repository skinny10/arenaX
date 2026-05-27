class AuthUser {
  final String id;
  final String username;
  final String email;
  final String role;

  AuthUser({
    required this.id,
    required this.username,
    required this.email,
    required this.role,
  });

  factory AuthUser.fromJson(Map<String, dynamic> json) {
    return AuthUser(
      id:       json['id'],
      username: json['username'],
      email:    json['email'],
      role:     json['role'],
    );
  }
}

class AuthResponse {
  final String   token;
  final AuthUser user;

  AuthResponse({required this.token, required this.user});

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      token: json['data']['token'],
      user:  AuthUser.fromJson(json['data']['user']),
    );
  }
}