import 'dart:convert';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/utils/http_client.dart';
import '../../../../core/utils/storage_service.dart';
import '../../domain/models/auth_response.dart';
import '../../domain/models/login_request.dart';
import '../../domain/models/register_request.dart';

class AuthRemoteDatasource {
  final HttpClient _client = HttpClient();

  Future<AuthResponse> login(LoginRequest request) async {
    try {
      final response = await _client.publicPost(
        ApiConstants.login,
        request.toJson(),
      );

      final body = jsonDecode(response.body);

      if (response.statusCode == 200 && body['success'] == true) {
        final authResponse = AuthResponse.fromJson(body);
        await StorageService.saveToken(authResponse.token);
        await StorageService.saveUser(
          id:       authResponse.user.id,
          role:     authResponse.user.role,
          username: authResponse.user.username,
        );
        return authResponse;
      }

      throw Exception(body['message'] ?? 'Error al iniciar sesión');
    } catch (e) {
      throw Exception(e.toString().replaceAll('Exception: ', ''));
    }
  }

  Future<AuthResponse> register(RegisterRequest request) async {
    try {
      final response = await _client.publicPost(
        ApiConstants.register,
        request.toJson(),
      );

      final body = jsonDecode(response.body);

      if (response.statusCode == 201 && body['success'] == true) {
        final authResponse = AuthResponse.fromJson(body);
        await StorageService.saveToken(authResponse.token);
        await StorageService.saveUser(
          id:       authResponse.user.id,
          role:     authResponse.user.role,
          username: authResponse.user.username,
        );
        return authResponse;
      }

      throw Exception(body['message'] ?? 'Error al registrarse');
    } catch (e) {
      throw Exception(e.toString().replaceAll('Exception: ', ''));
    }
  }
}