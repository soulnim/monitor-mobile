import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:uuid/uuid.dart';
import '../models/user.dart';
import 'storage_service.dart';

class AuthService {
  static const _uuid = Uuid();
  
  static String _hashPassword(String password) {
    final bytes = utf8.encode(password);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }
  
  static Future<User?> register({
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      final existingUser = StorageService.getCurrentUser();
      if (existingUser != null) {
        return null;
      }
      
      final user = User(
        id: _uuid.v4(),
        username: username,
        email: email,
        passwordHash: _hashPassword(password),
        createdAt: DateTime.now(),
      );
      
      await StorageService.saveCurrentUser(user);
      return user;
    } catch (e) {
      print('Registration error: $e');
      return null;
    }
  }
  
  static Future<User?> login({
    required String username,
    required String password,
  }) async {
    try {
      final user = StorageService.getCurrentUser();
      
      if (user == null) {
        return null;
      }
      
      if (user.username != username) {
        return null;
      }
      
      final passwordHash = _hashPassword(password);
      if (user.passwordHash != passwordHash) {
        return null;
      }
      
      return user;
    } catch (e) {
      print('Login error: $e');
      return null;
    }
  }
  
  static Future<void> logout() async {
    await StorageService.clearCurrentUser();
  }
  
  static bool isLoggedIn() {
    return StorageService.getCurrentUser() != null;
  }
  
  static User? getCurrentUser() {
    return StorageService.getCurrentUser();
  }
  
  static Future<bool> updateProfile({
    required String username,
    required String email,
  }) async {
    try {
      final user = StorageService.getCurrentUser();
      if (user == null) return false;
      
      final updatedUser = user.copyWith(
        username: username,
        email: email,
      );
      
      await StorageService.saveCurrentUser(updatedUser);
      return true;
    } catch (e) {
      print('Update profile error: $e');
      return false;
    }
  }
  
  static Future<bool> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      final user = StorageService.getCurrentUser();
      if (user == null) return false;
      
      final currentHash = _hashPassword(currentPassword);
      if (user.passwordHash != currentHash) {
        return false;
      }
      
      final updatedUser = user.copyWith(
        passwordHash: _hashPassword(newPassword),
      );
      
      await StorageService.saveCurrentUser(updatedUser);
      return true;
    } catch (e) {
      print('Change password error: $e');
      return false;
    }
  }
}
