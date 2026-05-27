import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/auth_viewmodel.dart';
import 'role_card.dart';

class RoleSelector extends StatelessWidget {
  const RoleSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<AuthViewModel>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 4,
              height: 20,
              decoration: BoxDecoration(
                color: const Color(0xFF7B61FF),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'ELIGE TU DESTINO',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 15,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        const Text(
          '¿Vienes a competir o a liderar la arena?',
          style: TextStyle(color: Colors.white54, fontSize: 12),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: RoleCard(
                role: 'PLAYER',
                label: 'JUGADOR',
                description: 'Compite en torneos y\nsube en el ranking.',
                icon: Icons.sports_esports,
                isSelected: vm.selectedRole == 'PLAYER',
                onTap: () => context.read<AuthViewModel>().selectRole('PLAYER'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: RoleCard(
                role: 'ORGANIZER',
                label: 'ORGANIZADOR',
                description: 'Crea eventos y gestiona\nequipos.',
                icon: Icons.emoji_events_outlined,
                isSelected: vm.selectedRole == 'ORGANIZER',
                onTap: () =>
                    context.read<AuthViewModel>().selectRole('ORGANIZER'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}