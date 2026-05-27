import 'package:flutter/material.dart';
import 'platform_selector.dart';

class ProfilePlatformSection extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onSelect;

  const ProfilePlatformSection({
    super.key,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'PLATAFORMA PRINCIPAL',
          style: TextStyle(
            color: Colors.white54,
            fontSize: 11,
            letterSpacing: 1.2,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        PlatformSelector(
          selected: selected,
          onSelect: onSelect,
        ),
      ],
    );
  }
}