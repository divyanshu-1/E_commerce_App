import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class LocalAuthStore {
  static const String _usersKey = 'local_users'; // Map<email, userJson>

  static Future<Map<String, dynamic>> _loadUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_usersKey);
    if (raw == null || raw.isEmpty) return {};
    try {
      final Map<String, dynamic> map = jsonDecode(raw) as Map<String, dynamic>;
      return map;
    } catch (_) {
      return {};
    }
  }

  static Future<void> _saveUsers(Map<String, dynamic> users) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_usersKey, jsonEncode(users));
  }

  static Future<String?> registerUser({
    required String firstName,
    required String lastName,
    required String email,
    required String phone,
    required String password,
  }) async {
    final users = await _loadUsers();
    if (users.containsKey(email)) {
      return 'Email already registered.';
    }
    users[email] = {
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'phone': phone,
      'password': password,
      'createdAt': DateTime.now().toIso8601String(),
    };
    await _saveUsers(users);
    // Temporary debug output to verify persistence
    try {
      final verified = await _loadUsers();
      print('LocalAuthStore.registerUser -> saved users: \'${verified.keys.toList()}\'');
    } catch (_) {}
    return null;
  }

  static Future<String?> validateLogin({
    required String email,
    required String password,
  }) async {
    final users = await _loadUsers();
    // Temporary debug output to verify load
    try {
      print('LocalAuthStore.validateLogin -> loaded users: \'${users.keys.toList()}\' | trying: $email');
    } catch (_) {}
    if (!users.containsKey(email)) {
      return 'No account found. Please sign up first.';
    }
    final user = users[email] as Map<String, dynamic>;
    if (user['password'] != password) {
      return 'Wrong password. Please try again.';
    }
    return null;
  }
}


