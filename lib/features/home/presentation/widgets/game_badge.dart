import 'package:flutter/material.dart';
import '../../domain/models/game_item.dart';

class GameBadge extends StatelessWidget {
  final GameItem game;

  const GameBadge({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white12),
          ),
          child: const Icon(Icons.sports_esports,
              color: Colors.white54, size: 26),
        ),
        const SizedBox(height: 6),
        Text(
          game.name,
          style: const TextStyle(color: Colors.white54, fontSize: 10),
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}