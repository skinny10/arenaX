import 'package:flutter/material.dart';
import '../../domain/models/auth_response.dart';
import '../../domain/models/login_request.dart';
import '../../domain/models/register_request.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';

class AuthViewModel extends ChangeNotifier {
  final LoginUseCase    loginUseCase;
  final RegisterUseCase registerUseCase;

  AuthViewModel({
    required this.loginUseCase,
    required this.registerUseCase,
  });

  bool     isLoading       = false;
  bool     obscurePassword = true;
  bool     obscureConfirm  = true;
  bool     rememberMe      = false;
  String   selectedRole    = 'PLAYER';
  String?  errorMessage;

  // ← El ViewModel ya no navega, solo expone estos dos valores
  bool     isSuccess = false;
  AuthUser? loggedUser;

  void togglePassword() {
    obscurePassword = !obscurePassword;
    notifyListeners();
  }

  void toggleConfirm() {
    obscureConfirm = !obscureConfirm;
    notifyListeners();
  }

  void toggleRememberMe(bool value) {
    rememberMe = value;
    notifyListeners();
  }

  void selectRole(String role) {
    selectedRole = role;
    notifyListeners();
  }

  // Limpia el estado al salir de la pantalla
  void resetState() {
    isSuccess    = false;
    loggedUser   = null;
    errorMessage = null;
    notifyListeners();
  }

  Future<void> login(String email, String password) async {
    isLoading    = true;
    isSuccess    = false;
    errorMessage = null;
    notifyListeners();

    try {
      final response = await loginUseCase.execute(
        LoginRequest(email: email, password: password),
      );
      loggedUser = response.user;
      isSuccess  = true;  // ← Screen escucha esto y navega
    } catch (e) {
      errorMessage = e.toString().replaceAll('Exception: ', '');
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> register({
    required String username,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    if (password != confirmPassword) {
      errorMessage = 'Las contraseñas no coinciden';
      notifyListeners();
      return;
    }

    isLoading    = true;
    isSuccess    = false;
    errorMessage = null;
    notifyListeners();

    try {
      final response = await registerUseCase.execute(
        RegisterRequest(
          username: username,
          email:    email,
          password: password,
          role:     selectedRole,
        ),
      );
      loggedUser = response.user;
      isSuccess  = true;  // ← Screen escucha esto y navega
    } catch (e) {
      errorMessage = e.toString().replaceAll('Exception: ', '');
    }

    isLoading = false;
    notifyListeners();
  }
}