import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StorageService {
  static const _storage = FlutterSecureStorage();

  static const _keyToken    = 'auth_token';
  static const _keyUserId   = 'user_id';
  static const _keyUserRole = 'user_role';
  static const _keyUsername = 'username';

  // Token
  static Future<void> saveToken(String token) =>
      _storage.write(key: _keyToken, value: token);

  static Future<String?> getToken() =>
      _storage.read(key: _keyToken);

  static Future<void> deleteToken() =>
      _storage.delete(key: _keyToken);

  // Usuario
  static Future<void> saveUser({
    required String id,
    required String role,
    required String username,
  }) async {
    await _storage.write(key: _keyUserId,   value: id);
    await _storage.write(key: _keyUserRole, value: role);
    await _storage.write(key: _keyUsername, value: username);
  }

  static Future<String?> getUserRole() =>
      _storage.read(key: _keyUserRole);

  static Future<String?> getUsername() =>
      _storage.read(key: _keyUsername);

  // Limpiar todo (logout)
  static Future<void> clear() => _storage.deleteAll();
}