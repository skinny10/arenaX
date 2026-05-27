import '../models/auth_response.dart';
import '../models/register_request.dart';
import '../repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository repository;
  RegisterUseCase({required this.repository});

  Future<AuthResponse> execute(RegisterRequest request) {
    return repository.register(request);
  }
}