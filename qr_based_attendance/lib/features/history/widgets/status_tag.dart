import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';

class StatusTag extends StatelessWidget {
  const StatusTag({super.key, required this.present});

  final bool present;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 76),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: present ? AppColors.mint : Colors.transparent,
        border: Border.all(color: present ? AppColors.mint : AppColors.red),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        present ? 'Present' : 'Absent',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: present ? AppColors.ink : AppColors.red,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
