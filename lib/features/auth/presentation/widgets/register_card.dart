import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/auth_viewmodel.dart';
import 'auth_field.dart';
import 'auth_button.dart';
import 'role_selector.dart';

class RegisterCard extends StatelessWidget {
  final TextEditingController usernameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController confirmController;

  const RegisterCard({
    super.key,
    required this.usernameController,
    required this.emailController,
    required this.passwordController,
    required this.confirmController,
  });

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<AuthViewModel>();

    return Column(
      children: [
        const RoleSelector(),
        const SizedBox(height: 24),
        AuthField(
          label: 'NOMBRE DE USUARIO',
          hint: 'Ej: ProGamer_X',
          prefixIcon: Icons.person_outline,
          controller: usernameController,
        ),
        const SizedBox(height: 16),
        AuthField(
          label: 'CORREO ELECTRÓNICO',
          hint: 'tu@ejemplo.com',
          prefixIcon: Icons.mail_outline,
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 16),
        AuthField(
          label: 'CONTRASEÑA',
          hint: 'Mínimo 8 caracteres',
          prefixIcon: Icons.lock_outline,
          controller: passwordController,
          obscure: vm.obscurePassword,
          suffix: IconButton(
            icon: Icon(
              vm.obscurePassword
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              color: Colors.white38,
            ),
            onPressed: () => context.read<AuthViewModel>().togglePassword(),
          ),
        ),
        const SizedBox(height: 16),
        AuthField(
          label: 'CONFIRMAR CONTRASEÑA',
          hint: 'Repite tu contraseña',
          prefixIcon: Icons.lock_outline,
          controller: confirmController,
          obscure: vm.obscureConfirm,
          suffix: IconButton(
            icon: Icon(
              vm.obscureConfirm
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              color: Colors.white38,
            ),
            onPressed: () => context.read<AuthViewModel>().toggleConfirm(),
          ),
        ),
        if (vm.errorMessage != null) ...[
          const SizedBox(height: 12),
          Text(
            vm.errorMessage!,
            style: const TextStyle(color: Colors.redAccent, fontSize: 12),
          ),
        ],
        const SizedBox(height: 24),
        AuthButton(
          label: 'CREAR CUENTA',
          isLoading: vm.isLoading,
          onPressed: () => context.read<AuthViewModel>().register(
                username: usernameController.text,
                email: emailController.text,
                password: passwordController.text,
                confirmPassword: confirmController.text,
              ),
        ),
      ],
    );
  }
}