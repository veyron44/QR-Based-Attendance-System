import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';

class HistoryHeader extends StatelessWidget {
  const HistoryHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
      child: Row(
        children: [
          IconButton(
            tooltip: 'Back',
            onPressed: () => Navigator.maybePop(context),
            icon: const Icon(Icons.chevron_left, color: AppColors.text),
            style: IconButton.styleFrom(
              fixedSize: const Size(44, 44),
              side: const BorderSide(color: AppColors.line),
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'Attendance history',
              style: TextStyle(
                color: AppColors.text,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
