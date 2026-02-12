import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import '../models/transaction.dart';
import '../models/task.dart';
import '../models/bill.dart';
import '../models/goal.dart';
import '../models/note.dart';
import '../models/event.dart';
import '../models/category.dart';

class StorageService {
  static late SharedPreferences _prefs;
  
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }
  
  // USER
  static Future<void> saveCurrentUser(User user) async {
    await _prefs.setString('currentUser', jsonEncode(user.toJson()));
  }
  
  static User? getCurrentUser() {
    final String? userJson = _prefs.getString('currentUser');
    if (userJson == null) return null;
    return User.fromJson(jsonDecode(userJson));
  }
  
  static Future<void> clearCurrentUser() async {
    await _prefs.remove('currentUser');
  }
  
  // TRANSACTIONS
  static Future<void> saveTransactions(List<Transaction> transactions) async {
    final String json = jsonEncode(transactions.map((t) => t.toJson()).toList());
    await _prefs.setString('transactions', json);
  }
  
  static List<Transaction> getTransactions() {
    final String? json = _prefs.getString('transactions');
    if (json == null) return [];
    final List<dynamic> list = jsonDecode(json);
    return list.map((item) => Transaction.fromJson(item)).toList();
  }
  
  static Future<void> addTransaction(Transaction transaction) async {
    final transactions = getTransactions();
    transactions.add(transaction);
    await saveTransactions(transactions);
  }
  
  static Future<void> updateTransaction(Transaction transaction) async {
    final transactions = getTransactions();
    final index = transactions.indexWhere((t) => t.id == transaction.id);
    if (index != -1) {
      transactions[index] = transaction;
      await saveTransactions(transactions);
    }
  }
  
  static Future<void> deleteTransaction(String id) async {
    final transactions = getTransactions();
    transactions.removeWhere((t) => t.id == id);
    await saveTransactions(transactions);
  }
  
  // TASKS
  static Future<void> saveTasks(List<Task> tasks) async {
    final String json = jsonEncode(tasks.map((t) => t.toJson()).toList());
    await _prefs.setString('tasks', json);
  }
  
  static List<Task> getTasks() {
    final String? json = _prefs.getString('tasks');
    if (json == null) return [];
    final List<dynamic> list = jsonDecode(json);
    return list.map((item) => Task.fromJson(item)).toList();
  }
  
  static Future<void> addTask(Task task) async {
    final tasks = getTasks();
    tasks.add(task);
    await saveTasks(tasks);
  }
  
  static Future<void> updateTask(Task task) async {
    final tasks = getTasks();
    final index = tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      tasks[index] = task;
      await saveTasks(tasks);
    }
  }
  
  static Future<void> deleteTask(String id) async {
    final tasks = getTasks();
    tasks.removeWhere((t) => t.id == id);
    await saveTasks(tasks);
  }
  
  // BILLS
  static Future<void> saveBills(List<Bill> bills) async {
    final String json = jsonEncode(bills.map((b) => b.toJson()).toList());
    await _prefs.setString('bills', json);
  }
  
  static List<Bill> getBills() {
    final String? json = _prefs.getString('bills');
    if (json == null) return [];
    final List<dynamic> list = jsonDecode(json);
    return list.map((item) => Bill.fromJson(item)).toList();
  }
  
  static Future<void> addBill(Bill bill) async {
    final bills = getBills();
    bills.add(bill);
    await saveBills(bills);
  }
  
  static Future<void> updateBill(Bill bill) async {
    final bills = getBills();
    final index = bills.indexWhere((b) => b.id == bill.id);
    if (index != -1) {
      bills[index] = bill;
      await saveBills(bills);
    }
  }
  
  static Future<void> deleteBill(String id) async {
    final bills = getBills();
    bills.removeWhere((b) => b.id == id);
    await saveBills(bills);
  }
  
  // GOALS
  static Future<void> saveGoals(List<Goal> goals) async {
    final String json = jsonEncode(goals.map((g) => g.toJson()).toList());
    await _prefs.setString('goals', json);
  }
  
  static List<Goal> getGoals() {
    final String? json = _prefs.getString('goals');
    if (json == null) return [];
    final List<dynamic> list = jsonDecode(json);
    return list.map((item) => Goal.fromJson(item)).toList();
  }
  
  static Future<void> addGoal(Goal goal) async {
    final goals = getGoals();
    goals.add(goal);
    await saveGoals(goals);
  }
  
  static Future<void> updateGoal(Goal goal) async {
    final goals = getGoals();
    final index = goals.indexWhere((g) => g.id == goal.id);
    if (index != -1) {
      goals[index] = goal;
      await saveGoals(goals);
    }
  }
  
  static Future<void> deleteGoal(String id) async {
    final goals = getGoals();
    goals.removeWhere((g) => g.id == id);
    await saveGoals(goals);
  }
  
  // NOTES
  static Future<void> saveNotes(List<Note> notes) async {
    final String json = jsonEncode(notes.map((n) => n.toJson()).toList());
    await _prefs.setString('notes', json);
  }
  
  static List<Note> getNotes() {
    final String? json = _prefs.getString('notes');
    if (json == null) return [];
    final List<dynamic> list = jsonDecode(json);
    return list.map((item) => Note.fromJson(item)).toList();
  }
  
  static Future<void> addNote(Note note) async {
    final notes = getNotes();
    notes.add(note);
    await saveNotes(notes);
  }
  
  static Future<void> updateNote(Note note) async {
    final notes = getNotes();
    final index = notes.indexWhere((n) => n.id == note.id);
    if (index != -1) {
      notes[index] = note;
      await saveNotes(notes);
    }
  }
  
  static Future<void> deleteNote(String id) async {
    final notes = getNotes();
    notes.removeWhere((n) => n.id == id);
    await saveNotes(notes);
  }
  
  // EVENTS
  static Future<void> saveEvents(List<Event> events) async {
    final String json = jsonEncode(events.map((e) => e.toJson()).toList());
    await _prefs.setString('events', json);
  }
  
  static List<Event> getEvents() {
    final String? json = _prefs.getString('events');
    if (json == null) return [];
    final List<dynamic> list = jsonDecode(json);
    return list.map((item) => Event.fromJson(item)).toList();
  }
  
  static Future<void> addEvent(Event event) async {
    final events = getEvents();
    events.add(event);
    await saveEvents(events);
  }
  
  static Future<void> deleteEvent(String id) async {
    final events = getEvents();
    events.removeWhere((e) => e.id == id);
    await saveEvents(events);
  }
  
  // CATEGORIES
  static Future<void> saveCategories(List<Category> categories) async {
    final String json = jsonEncode(categories.map((c) => c.toJson()).toList());
    await _prefs.setString('categories', json);
  }
  
  static List<Category> getCategories() {
    final String? json = _prefs.getString('categories');
    if (json == null) return _getDefaultCategories();
    final List<dynamic> list = jsonDecode(json);
    return list.map((item) => Category.fromJson(item)).toList();
  }
  
  static List<Category> _getDefaultCategories() {
    return [
      Category(id: '1', name: 'Salary', type: 'income', icon: '💰', color: '#10B981'),
      Category(id: '2', name: 'Food', type: 'expense', icon: '🍔', color: '#EF4444'),
      Category(id: '3', name: 'Transport', type: 'expense', icon: '🚗', color: '#F59E0B'),
      Category(id: '4', name: 'Shopping', type: 'expense', icon: '🛍️', color: '#8B5CF6'),
      Category(id: '5', name: 'Bills', type: 'expense', icon: '📄', color: '#EF4444'),
    ];
  }
  
  static Future<void> saveSetting(String key, String value) async {
    await _prefs.setString('setting_$key', value);
  }
  
  static String? getSetting(String key) {
    return _prefs.getString('setting_$key');
  }
  
  static Future<void> clearAllData() async {
    await _prefs.clear();
  }
}
