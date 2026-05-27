import 'package:flutter/material.dart';

class PlatformSelector extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onSelect;

  const PlatformSelector({
    super.key,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final platforms = [
      {'label': 'PC',      'icon': Icons.computer},
      {'label': 'MOBILE',  'icon': Icons.smartphone},
      {'label': 'CONSOLA', 'icon': Icons.gamepad_outlined},
    ];

    return Row(
      children: platforms.map((p) {
        final label      = p['label'] as String;
        final icon       = p['icon'] as IconData;
        final isSelected = selected == label;

        return Expanded(
          child: GestureDetector(
            onTap: () => onSelect(label),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: isSelected
                    ? Theme.of(context).colorScheme.primary.withOpacity(0.2)
                    : Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected
                      ? Theme.of(context).colorScheme.primary
                      : Colors.white12,
                ),
              ),
              child: Column(
                children: [
                  Icon(icon,
                      color: isSelected
                          ? Theme.of(context).colorScheme.primary
                          : Colors.white38),
                  const SizedBox(height: 6),
                  Text(
                    label,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.white38,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}