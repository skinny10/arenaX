import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class RememberMeRow extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;

  const RememberMeRow({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(
          value: value,
          onChanged: onChanged,
          side: const BorderSide(color: AppColors.textHint),
          activeColor: AppColors.primary,
        ),
        const Text(
          'Recordar mi sesión en este dispositivo',
          style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
        ),
      ],
    );
  }
}