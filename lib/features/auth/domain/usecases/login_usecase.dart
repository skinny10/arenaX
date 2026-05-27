import '../models/auth_response.dart';
import '../models/login_request.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repository;
  LoginUseCase({required this.repository});

  Future<AuthResponse> execute(LoginRequest request) {
    return repository.login(request);
  }
}