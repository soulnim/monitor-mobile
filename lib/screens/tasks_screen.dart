import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../services/storage_service.dart';
import '../services/auth_service.dart';
import '../models/task.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});
  
  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  List<Task> _tasks = [];
  
  @override
  void initState() {
    super.initState();
    _loadTasks();
  }
  
  void _loadTasks() {
    setState(() => _tasks = StorageService.getTasks());
  }
  
  Future<void> _addTask() async {
    final titleController = TextEditingController();
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Task'),
        content: TextField(
          controller: titleController,
          decoration: const InputDecoration(labelText: 'Task title'),
          autofocus: true,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('Add')),
        ],
      ),
    );
    
    if (result == true && titleController.text.isNotEmpty) {
      final user = AuthService.getCurrentUser();
      final task = Task(
        id: const Uuid().v4(),
        userId: user?.id ?? '',
        title: titleController.text,
        description: '',
        completed: false,
        priority: 'medium',
        createdAt: DateTime.now(),
      );
      await StorageService.addTask(task);
      _loadTasks();
    }
  }
  
  Future<void> _toggleTask(Task task) async {
    final updated = task.copyWith(completed: !task.completed);
    await StorageService.updateTask(updated);
    _loadTasks();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _tasks.isEmpty
          ? const Center(child: Text('No tasks\nTap + to add'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _tasks.length,
              itemBuilder: (context, index) {
                final task = _tasks[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: Checkbox(
                      value: task.completed,
                      onChanged: (_) => _toggleTask(task),
                    ),
                    title: Text(
                      task.title,
                      style: TextStyle(decoration: task.completed ? TextDecoration.lineThrough : null),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addTask,
        child: const Icon(Icons.add),
      ),
    );
  }
}