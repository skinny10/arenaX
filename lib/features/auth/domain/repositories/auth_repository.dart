import '../models/auth_response.dart';
import '../models/login_request.dart';
import '../models/register_request.dart';

abstract class AuthRepository {
  Future<AuthResponse> login(LoginRequest request);
  Future<AuthResponse> register(RegisterRequest request);
}