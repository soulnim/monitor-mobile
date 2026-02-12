import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    final user = AuthService.getCurrentUser();
    
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Settings', style: AppTheme.headingLarge),
        const SizedBox(height: 24),
        Card(
          child: ListTile(
            leading: const Icon(Icons.person),
            title: Text(user?.username ?? 'Unknown'),
            subtitle: Text(user?.email ?? 'No email'),
          ),
        ),
        const Card(
          child: ListTile(
            leading: Icon(Icons.notifications),
            title: Text('Notifications'),
          ),
        ),
        const Card(
          child: ListTile(
            leading: Icon(Icons.info),
            title: Text('About'),
            subtitle: Text('Version 1.0.0'),
          ),
        ),
      ],
    );
  }
}