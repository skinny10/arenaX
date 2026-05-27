import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../viewmodels/auth_viewmodel.dart';
import 'auth_field.dart';
import 'auth_button.dart';
import 'remember_me_row.dart';

class LoginCard extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;

  const LoginCard({
    super.key,
    required this.emailController,
    required this.passwordController,
  });

  @override
  Widget build(BuildContext context) {
    final vm     = context.watch<AuthViewModel>();
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(
            child: Text(
              'BIENVENIDO',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
                fontSize: 22,
                letterSpacing: 2,
              ),
            ),
          ),
          const SizedBox(height: 6),
          const Center(
            child: Text(
              'Inicia sesión para entrar a la arena.',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
            ),
          ),
          const SizedBox(height: 28),
          AuthField(
            label: 'CORREO ELECTRÓNICO',
            hint: 'jugador@arenax.com',
            prefixIcon: Icons.mail_outline,
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'CONTRASEÑA',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11,
                  letterSpacing: 1.2,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          AuthField(
            label: '',
            hint: '••••••••',
            prefixIcon: Icons.lock_outline,
            controller: passwordController,
            obscure: vm.obscurePassword,
            suffix: IconButton(
              icon: Icon(
                vm.obscurePassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: AppColors.textHint,
              ),
              onPressed: () => context.read<AuthViewModel>().togglePassword(),
            ),
          ),
          const SizedBox(height: 16),
          RememberMeRow(
            value: vm.rememberMe,
            onChanged: (v) =>
                context.read<AuthViewModel>().toggleRememberMe(v ?? false),
          ),
          const SizedBox(height: 24),
          if (vm.errorMessage != null) ...[
            Text(
              vm.errorMessage!,
              style: const TextStyle(color: Colors.redAccent, fontSize: 12),
            ),
            const SizedBox(height: 12),
          ],
          AuthButton(
            label: 'INICIAR SESIÓN',
            isLoading: vm.isLoading,
            onPressed: () => context.read<AuthViewModel>().login(
                  emailController.text,
                  passwordController.text,
                ),
          ),
        ],
      ),
    );
  }
}