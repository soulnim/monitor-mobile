import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class GoalsScreen extends StatelessWidget {
  const GoalsScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.flag, size: 64, color: AppTheme.textSecondary),
          SizedBox(height: 16),
          Text('Goals Screen', style: AppTheme.headingMedium),
          Text('Coming soon!', style: AppTheme.bodyMedium),
        ],
      ),
    );
  }
}