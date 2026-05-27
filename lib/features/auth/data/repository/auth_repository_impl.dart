import '../../domain/models/auth_response.dart';
import '../../domain/models/login_request.dart';
import '../../domain/models/register_request.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasource/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource datasource;
  AuthRepositoryImpl({required this.datasource});

  @override
  Future<AuthResponse> login(LoginRequest request) {
    return datasource.login(request);
  }

  @override
  Future<AuthResponse> register(RegisterRequest request) {
    return datasource.register(request);
  }
}