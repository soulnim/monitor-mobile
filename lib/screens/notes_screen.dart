import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.note, size: 64, color: AppTheme.textSecondary),
          SizedBox(height: 16),
          Text('Notes Screen', style: AppTheme.headingMedium),
          Text('Coming soon!', style: AppTheme.bodyMedium),
        ],
      ),
    );
  }
}