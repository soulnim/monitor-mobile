import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class BillsScreen extends StatelessWidget {
  const BillsScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.receipt_long, size: 64, color: AppTheme.textSecondary),
          SizedBox(height: 16),
          Text('Bills Screen', style: AppTheme.headingMedium),
          Text('Coming soon!', style: AppTheme.bodyMedium),
        ],
      ),
    );
  }
}