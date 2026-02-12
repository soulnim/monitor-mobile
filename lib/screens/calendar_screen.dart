import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.calendar_today, size: 64, color: AppTheme.textSecondary),
          SizedBox(height: 16),
          Text('Calendar Screen', style: AppTheme.headingMedium),
          Text('Coming soon!', style: AppTheme.bodyMedium),
        ],
      ),
    );
  }
}