import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';
import '../services/storage_service.dart';
import '../services/auth_service.dart';
import '../models/transaction.dart';
import '../theme/app_theme.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});
  
  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  List<Transaction> _transactions = [];
  
  @override
  void initState() {
    super.initState();
    _loadTransactions();
  }
  
  void _loadTransactions() {
    setState(() {
      _transactions = StorageService.getTransactions();
      _transactions.sort((a, b) => b.date.compareTo(a.date));
    });
  }
  
  Future<void> _addTransaction() async {
    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (context) => const _AddTransactionDialog(),
    );
    
    if (result != null) {
      final user = AuthService.getCurrentUser();
      final transaction = Transaction(
        id: const Uuid().v4(),
        userId: user?.id ?? '',
        amount: result['amount'],
        type: result['type'],
        category: result['category'],
        description: result['description'],
        date: result['date'],
        createdAt: DateTime.now(),
      );
      
      await StorageService.addTransaction(transaction);
      _loadTransactions();
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _transactions.isEmpty
          ? const Center(child: Text('No transactions\nTap + to add'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _transactions.length,
              itemBuilder: (context, index) {
                final t = _transactions[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: t.isIncome ? AppTheme.incomeColor.withOpacity(0.1) : AppTheme.expenseColor.withOpacity(0.1),
                      child: Icon(t.isIncome ? Icons.arrow_upward : Icons.arrow_downward, color: t.isIncome ? AppTheme.incomeColor : AppTheme.expenseColor),
                    ),
                    title: Text(t.category),
                    subtitle: Text('${t.description}\n${DateFormat('MMM d, y').format(t.date)}'),
                    trailing: Text(
                      '${t.isIncome ? '+' : '-'}\$${t.amount.toStringAsFixed(2)}',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: t.isIncome ? AppTheme.incomeColor : AppTheme.expenseColor),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addTransaction,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _AddTransactionDialog extends StatefulWidget {
  const _AddTransactionDialog();
  
  @override
  State<_AddTransactionDialog> createState() => _AddTransactionDialogState();
}

class _AddTransactionDialogState extends State<_AddTransactionDialog> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _descriptionController = TextEditingController();
  String _type = 'expense';
  String _category = 'Food';
  DateTime _date = DateTime.now();
  
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Transaction'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<String>(
              value: _type,
              decoration: const InputDecoration(labelText: 'Type'),
              items: const [
                DropdownMenuItem(value: 'income', child: Text('Income')),
                DropdownMenuItem(value: 'expense', child: Text('Expense')),
              ],
              onChanged: (value) => setState(() => _type = value!),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _amountController,
              decoration: const InputDecoration(labelText: 'Amount'),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value == null || value.isEmpty) return 'Required';
                if (double.tryParse(value) == null) return 'Invalid';
                return null;
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _category,
              decoration: const InputDecoration(labelText: 'Category'),
              items: const [
                DropdownMenuItem(value: 'Food', child: Text('Food')),
                DropdownMenuItem(value: 'Transport', child: Text('Transport')),
                DropdownMenuItem(value: 'Shopping', child: Text('Shopping')),
                DropdownMenuItem(value: 'Salary', child: Text('Salary')),
              ],
              onChanged: (value) => setState(() => _category = value!),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(labelText: 'Description'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              Navigator.pop(context, {
                'type': _type,
                'amount': double.parse(_amountController.text),
                'category': _category,
                'description': _descriptionController.text,
                'date': _date,
              });
            }
          },
          child: const Text('Add'),
        ),
      ],
    );
  }
}