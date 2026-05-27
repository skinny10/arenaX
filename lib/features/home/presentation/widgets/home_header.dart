import 'package:flutter/material.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: const [
                Text(
                  'Hola, Alex ',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text('👋', style: TextStyle(fontSize: 22)),
              ],
            ),
            const SizedBox(height: 4),
            const Text(
              '¿Listo para el siguiente nivel hoy?',
              style: TextStyle(color: Colors.white54, fontSize: 13),
            ),
          ],
        ),
        GestureDetector(
          onTap: () => Navigator.pushNamed(context, '/edit-profile'),
          child: CircleAvatar(
            radius: 22,
            backgroundColor: const Color(0xFF2A2A2A),
            child: Icon(Icons.person, color: Colors.white70),
          ),
        ),
      ],
    );
  }
}