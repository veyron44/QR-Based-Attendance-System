import 'package:flutter/material.dart';

import '../data/sample_records.dart';
import '../models/attendance_record.dart';
import '../../../theme/app_colors.dart';
import '../widgets/history_header.dart';
import '../widgets/record_card.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key, this.records});

  /// Pass real records here. Sample data is shown when null.
  final List<AttendanceRecord>? records;

  @override
  Widget build(BuildContext context) {
    final items = records ?? sampleRecords;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            const HistoryHeader(),
            Expanded(
              child: items.isEmpty
                  ? const Center(
                      child: Text(
                        'No classes recorded yet.',
                        style: TextStyle(color: AppColors.muted),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                      itemCount: items.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (_, i) => RecordCard(items[i]),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
