import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../widgets/history_table.dart';

class FullHistoryScreen extends StatelessWidget {
  const FullHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.veryLightGrey,
      appBar: AppBar(
        title: const Text('Transaction History'),
        backgroundColor: AppColors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(children: [Expanded(child: HistoryTable())]),
      ),
    );
  }
}
