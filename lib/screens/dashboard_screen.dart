import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../services/auth_service.dart';
import '../services/storage_service.dart';
import '../theme/app_theme.dart';
import 'login_screen.dart';
import 'transactions_screen.dart';
import 'tasks_screen.dart';
import 'bills_screen.dart';
import 'goals_screen.dart';
import 'notes_screen.dart';
import 'calendar_screen.dart';
import 'settings_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});
  
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;
  double _monthlyIncome = 0;
  double _monthlyExpense = 0;
  int _pendingTasks = 0;
  
  @override
  void initState() {
    super.initState();
    _loadStats();
  }
  
  void _loadStats() {
    final transactions = StorageService.getTransactions();
    final tasks = StorageService.getTasks();
    final now = DateTime.now();
    final currentMonth = DateTime(now.year, now.month);
    
    double income = 0;
    double expense = 0;
    
    for (var transaction in transactions) {
      if (transaction.date.isAfter(currentMonth)) {
        if (transaction.isIncome) {
          income += transaction.amount;
        } else {
          expense += transaction.amount;
        }
      }
    }
    
    final pending = tasks.where((t) => !t.completed).length;
    
    setState(() {
      _monthlyIncome = income;
      _monthlyExpense = expense;
      _pendingTasks = pending;
    });
  }
  
  void _onNavItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }
  
  Future<void> _logout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
    
    if (confirmed == true && mounted) {
      await AuthService.logout();
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }
  
  Widget _getScreen() {
    switch (_selectedIndex) {
      case 0: return _buildOverview();
      case 1: return const TransactionsScreen();
      case 2: return const TasksScreen();
      case 3: return const BillsScreen();
      case 4: return const GoalsScreen();
      case 5: return const NotesScreen();
      case 6: return const CalendarScreen();
      case 7: return const SettingsScreen();
      default: return _buildOverview();
    }
  }
  
  Widget _buildOverview() {
    final user = AuthService.getCurrentUser();
    final currencyFormat = NumberFormat.currency(symbol: '\$');
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Welcome, ${user?.username ?? 'User'}!', style: AppTheme.headingLarge),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(child: _StatCard(title: 'Income', value: currencyFormat.format(_monthlyIncome), icon: Icons.arrow_upward, color: AppTheme.incomeColor)),
              const SizedBox(width: 16),
              Expanded(child: _StatCard(title: 'Expenses', value: currencyFormat.format(_monthlyExpense), icon: Icons.arrow_downward, color: AppTheme.expenseColor)),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _StatCard(title: 'Savings', value: currencyFormat.format(_monthlyIncome - _monthlyExpense), icon: Icons.savings_outlined, color: AppTheme.accentColor)),
              const SizedBox(width: 16),
              Expanded(child: _StatCard(title: 'Tasks', value: '$_pendingTasks', icon: Icons.task_outlined, color: AppTheme.warningColor)),
            ],
          ),
        ],
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MONITOR'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _loadStats),
          IconButton(icon: const Icon(Icons.logout), onPressed: _logout),
        ],
      ),
      body: _getScreen(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onNavItemTapped,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard_outlined), label: 'Dashboard'),
          NavigationDestination(icon: Icon(Icons.account_balance_wallet_outlined), label: 'Transactions'),
          NavigationDestination(icon: Icon(Icons.task_outlined), label: 'Tasks'),
          NavigationDestination(icon: Icon(Icons.receipt_outlined), label: 'Bills'),
          NavigationDestination(icon: Icon(Icons.flag_outlined), label: 'Goals'),
          NavigationDestination(icon: Icon(Icons.note_outlined), label: 'Notes'),
          NavigationDestination(icon: Icon(Icons.calendar_today_outlined), label: 'Calendar'),
          NavigationDestination(icon: Icon(Icons.settings_outlined), label: 'Settings'),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  
  const _StatCard({required this.title, required this.value, required this.icon, required this.color});
  
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 24),
                const SizedBox(width: 8),
                Text(title, style: AppTheme.bodyMedium),
              ],
            ),
            const SizedBox(height: 8),
            Text(value, style: AppTheme.headingMedium.copyWith(color: color)),
          ],
        ),
      ),
    );
  }
}