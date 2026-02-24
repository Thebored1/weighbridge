import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../database/database.dart';
import '../database/database_provider.dart';

/// User roles
enum UserRole {
  admin,
  operator;

  static UserRole fromString(String role) {
    switch (role.toLowerCase()) {
      case 'admin':
        return UserRole.admin;
      case 'operator':
        return UserRole.operator;
      default:
        return UserRole.operator;
    }
  }
}

/// Authentication service for managing user sessions
class AuthService extends ChangeNotifier {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  User? _currentUser;
  final AppDatabase _db = DatabaseProvider().database;

  /// Get current logged-in user
  User? get currentUser => _currentUser;

  /// Check if user is logged in
  bool get isLoggedIn => _currentUser != null;

  /// Get current user role
  UserRole? get currentUserRole {
    if (_currentUser == null) return null;
    return UserRole.fromString(_currentUser!.role);
  }

  /// Check if current user is admin
  bool get isAdmin => currentUserRole == UserRole.admin;

  /// Check if current user is operator
  bool get isOperator => currentUserRole == UserRole.operator;

  /// Login with username and password
  Future<bool> login(String username, String password) async {
    try {
      // Authenticate user
      final user = await _db.userDao.authenticateUser(username, password);

      if (user != null) {
        _currentUser = user;
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('Login error: $e');
      return false;
    }
  }

  /// Logout current user
  Future<void> logout() async {
    _currentUser = null;
    notifyListeners();
  }

  /// Check if user has permission to access a feature
  bool hasPermission(String permission) {
    if (_currentUser == null) return false;

    switch (permission) {
      case 'configuration':
        return isAdmin;
      case 'weighbridge_operations':
        return true; // Both admin and operator can access
      default:
        return false;
    }
  }

  // --- Persistence Logic ---

  static const String keyUsername = 'auth_username';
  static const String keyPassword =
      'auth_password'; // NOTE: In prod, use FlutterSecureStorage
  static const String keyRemember = 'auth_remember';

  /// Save credentials if "Remember Me" is checked
  Future<void> persistSession(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(keyUsername, username);
    await prefs.setString(keyPassword, password);
    await prefs.setBool(keyRemember, true);
  }

  /// Clear persisted credentials
  Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(keyUsername);
    await prefs.remove(keyPassword);
    await prefs.setBool(keyRemember, false);
  }

  /// Attempt to restore session from storage
  Future<bool> tryAutoLogin() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(keyRemember) != true) return false;

    final username = prefs.getString(keyUsername);
    final password = prefs.getString(keyPassword);

    if (username != null && password != null) {
      return await login(username, password);
    }
    return false;
  }
}
