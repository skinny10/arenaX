import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/auth_viewmodel.dart';
import '../widgets/auth_logo.dart';
import '../widgets/login_card.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController    = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Navega según el rol — responsabilidad de la Screen
  void _navigateByRole(String role) {
    switch (role) {
      case 'ORGANIZER':
        Navigator.pushReplacementNamed(context, '/home-organizer');
        break;
      case 'PLAYER':
      default:
        Navigator.pushReplacementNamed(context, '/home');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Escucha cambios del ViewModel
    final vm = context.watch<AuthViewModel>();

    // Cuando isSuccess cambia a true, navega
    if (vm.isSuccess && vm.loggedUser != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _navigateByRole(vm.loggedUser!.role);
        vm.resetState();
      });
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 48),
              const AuthLogo(),
              const SizedBox(height: 40),
              LoginCard(
                emailController:    _emailController,
                passwordController: _passwordController,
              ),
              const SizedBox(height: 32),
              _FooterLinks(),
            ],
          ),
        ),
      ),
    );
  }
}

class _FooterLinks extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              '¿Aún no eres miembro? ',
              style: TextStyle(color: Colors.white54, fontSize: 13),
            ),
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/register'),
              child: Text(
                'CREAR CUENTA',
                style: TextStyle(
                  color: colors.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('PRIVACIDAD', style: TextStyle(color: Colors.white30, fontSize: 10, letterSpacing: 1)),
            SizedBox(width: 16),
            Text('TÉRMINOS',   style: TextStyle(color: Colors.white30, fontSize: 10, letterSpacing: 1)),
            SizedBox(width: 16),
            Text('SOPORTE',    style: TextStyle(color: Colors.white30, fontSize: 10, letterSpacing: 1)),
          ],
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}