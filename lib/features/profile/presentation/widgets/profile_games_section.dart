import 'package:flutter/material.dart';
import 'game_chip.dart';

class ProfileGamesSection extends StatelessWidget {
  final List<String> allGames;
  final List<String> selectedGames;
  final ValueChanged<String> onToggle;

  const ProfileGamesSection({
    super.key,
    required this.allGames,
    required this.selectedGames,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'JUEGOS FAVORITOS',
          style: TextStyle(
            color: Colors.white54,
            fontSize: 11,
            letterSpacing: 1.2,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: allGames
              .map((g) => GameChip(
                    name: g,
                    isSelected: selectedGames.contains(g),
                    onTap: () => onToggle(g),
                  ))
              .toList(),
        ),
      ],
    );
  }
}